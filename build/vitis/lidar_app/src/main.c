#include <stddef.h>
#include <stdint.h>

#include "xil_io.h"
#include "xil_printf.h"
#include "xparameters.h"
#include "xtime_l.h"
#include "xuartps.h"

/* AXI GPIO channel 1 writes a command. Channel 2 reads a packed XY result. */
#define COMMAND_REG XPAR_SCAN_IO_BASEADDR
#define XY_REG (XPAR_SCAN_IO_BASEADDR + 8U)
#define STATUS_REG XPAR_SCAN_STATUS_BASEADDR
#define UART_BASE XPAR_PS7_UART_1_BASEADDR
#define UART_BAUD 115200U
#define TAG_BIT UINT32_C(0x80000000)
#define AVAILABLE_TO_PUSH UINT32_C(0x40000000)
#define AVAILABLE_TO_POP UINT32_C(0x20000000)
#define COMMAND_ERROR UINT32_C(0x08000000)
#define GUIDANCE_SUPPORTED UINT32_C(0x20)
#define GUIDANCE_TELEMETRY_MASK UINT32_C(0xFC)
#define REQUEST_GUIDANCE UINT16_C(0x8000)
#define BEGIN_FRAME UINT32_C(0x10000000)
#define POP_RESULT UINT32_C(0x20000000)
#define END_FRAME UINT32_C(0x30000000)
#define READ_STAT UINT32_C(0x40000000)
#define ABORT_FRAME UINT32_C(0x50000000)
#define MAX_POINTS 360U
#define FIFO_DEPTH 16U
#define REQUEST_HEADER 6U
#define RESPONSE_HEADER 9U
#define SCAN_STATS_BYTES 24U
#define RESPONSE_POINTS_OFFSET (RESPONSE_HEADER + SCAN_STATS_BYTES)
#define REQUEST_MAGIC_1 0xC1U
#define REQUEST_MAGIC_2 'B'
#define RESPONSE_MAGIC_2 'V'

/* Rover drive stage. Present only in the build_rover.tcl hardware. */
#define DRIVE_MAGIC 'D'
#define DRIVE_REPLY_MAGIC 'E'
#define DRIVE_REQUEST_BYTES 7U          /* u16 sequence, u8 flags, i16 left, i16 right */
#define DRIVE_REPLY_BYTES 11U           /* u16 sequence, u8 status, u32 counts, u32 status */
#define DRIVE_FLAG_ENABLE 0x01U
#define DRIVE_FLAG_AUTO 0x02U
#define DRIVE_FLAG_INVERT_LEFT 0x04U
#define DRIVE_FLAG_INVERT_RIGHT 0x08U
#define DRIVE_ENABLE_BIT UINT32_C(0x00040000)
#define DRIVE_AUTO_BIT UINT32_C(0x00080000)
#define DRIVE_HEARTBEAT_BIT UINT32_C(0x80000000)
#define DRIVE_BLOCK_ID UINT32_C(0xD)

#ifdef XPAR_DRIVE_IO_BASEADDR
#define DRIVE_REG XPAR_DRIVE_IO_BASEADDR
#define COUNTS_REG (XPAR_DRIVE_IO_BASEADDR + 8U)
#define DRIVE_STATUS_REG XPAR_DRIVE_STATUS_BASEADDR
static int drive_present;
static uint32_t drive_heartbeat;
#endif

static uint8_t request[REQUEST_HEADER + 4U * MAX_POINTS + 2U];
static uint8_t response[RESPONSE_POINTS_OFFSET + 5U * MAX_POINTS + 2U];

static uint16_t get_u16(const uint8_t *bytes)
{
    return (uint16_t)((uint16_t)bytes[0] | ((uint16_t)bytes[1] << 8));
}

static void put_u16(uint8_t *bytes, uint16_t value)
{
    bytes[0] = (uint8_t)value;
    bytes[1] = (uint8_t)(value >> 8);
}

static void put_u32(uint8_t *bytes, uint32_t value)
{
    put_u16(bytes, (uint16_t)value);
    put_u16(bytes + 2, (uint16_t)(value >> 16));
}

static uint16_t crc16(const uint8_t *data, unsigned length)
{
    uint16_t crc = UINT16_C(0xFFFF);
    for (unsigned i = 0; i < length; ++i) {
        crc ^= (uint16_t)((uint16_t)data[i] << 8);
        for (unsigned bit = 0; bit < 8; ++bit) {
            const unsigned polynomial = (crc & 0x8000U) ? 0x1021U : 0U;
            crc = (uint16_t)(((unsigned)crc << 1) ^ polynomial);
        }
    }
    return crc;
}

static XTime current_ticks(void)
{
    XTime now;
    XTime_GetTime(&now);
    return now;
}

static int read_uart(uint8_t *destination, unsigned length, XTime deadline)
{
    for (unsigned i = 0; i < length; ++i) {
        while (!XUartPs_IsReceiveData(UART_BASE)) {
            if (current_ticks() >= deadline) {
                return 0;
            }
        }
        destination[i] = (uint8_t)XUartPs_ReadReg(UART_BASE, XUARTPS_FIFO_OFFSET);
    }
    return 1;
}

/* Returns the packet type: REQUEST_MAGIC_2 for a scan, DRIVE_MAGIC for a drive command. */
static uint8_t wait_for_request(void)
{
    uint8_t previous = 0;
    for (;;) {
        uint8_t byte = XUartPs_RecvByte(UART_BASE);
        if (previous == REQUEST_MAGIC_1 && (byte == REQUEST_MAGIC_2 || byte == DRIVE_MAGIC)) {
            return byte;
        }
        previous = byte;
    }
}

static void send_drive_reply(uint16_t sequence, uint8_t status_byte,
                             uint32_t counts, uint32_t drive_status)
{
    uint8_t reply[DRIVE_REPLY_BYTES + 2U];
    put_u16(reply, sequence);
    reply[2] = status_byte;
    put_u32(reply + 3, counts);
    put_u32(reply + 7, drive_status);
    put_u16(reply + DRIVE_REPLY_BYTES, crc16(reply, DRIVE_REPLY_BYTES));
    XUartPs_SendByte(UART_BASE, REQUEST_MAGIC_1);
    XUartPs_SendByte(UART_BASE, DRIVE_REPLY_MAGIC);
    for (unsigned i = 0; i < DRIVE_REPLY_BYTES + 2U; ++i) {
        XUartPs_SendByte(UART_BASE, reply[i]);
    }
}

/* Translate a validated host command into the drive_control register word. */
static int encode_drive_word(uint8_t flags, int16_t left, int16_t right, uint32_t *word)
{
    const int automatic = (flags & DRIVE_FLAG_AUTO) != 0U;
    if ((flags & ~0x0FU) != 0U || left < -255 || left > 255 || right < -255 || right > 255
            || (automatic && (left < 0 || right < 0))) {
        return 0;
    }
    uint32_t value = (uint32_t)(left < 0 ? -left : left)
                   | ((uint32_t)(right < 0 ? -right : right) << 8);
    if (left < 0) {
        value |= UINT32_C(1) << 16;
    }
    if (right < 0) {
        value |= UINT32_C(1) << 17;
    }
    if ((flags & DRIVE_FLAG_ENABLE) != 0U) {
        value |= DRIVE_ENABLE_BIT;
    }
    if (automatic) {
        value |= DRIVE_AUTO_BIT;
    }
    value |= (uint32_t)((flags >> 2) & 3U) << 20;
    *word = value;
    return 1;
}

static void handle_drive_request(void)
{
    uint8_t body[DRIVE_REQUEST_BYTES + 2U];
    if (!read_uart(body, sizeof body, current_ticks() + COUNTS_PER_SECOND / 4U)) {
        return;
    }
    const uint16_t sequence = get_u16(body);
    if (crc16(body, DRIVE_REQUEST_BYTES) != get_u16(body + DRIVE_REQUEST_BYTES)) {
        send_drive_reply(sequence, 2, 0, 0);
        return;
    }
#ifdef XPAR_DRIVE_IO_BASEADDR
    uint32_t word;
    if (!drive_present) {
        send_drive_reply(sequence, 3, 0, 0);
        return;
    }
    if (!encode_drive_word(body[2], (int16_t)get_u16(body + 3), (int16_t)get_u16(body + 5), &word)) {
        word = 0;                       /* invalid request: disarm */
        drive_heartbeat ^= DRIVE_HEARTBEAT_BIT;
        Xil_Out32(DRIVE_REG, word | drive_heartbeat);
        send_drive_reply(sequence, 1, Xil_In32(COUNTS_REG), Xil_In32(DRIVE_STATUS_REG));
        return;
    }
    /* Each accepted packet toggles the heartbeat that feeds the PL watchdog. */
    drive_heartbeat ^= DRIVE_HEARTBEAT_BIT;
    Xil_Out32(DRIVE_REG, word | drive_heartbeat);
    send_drive_reply(sequence, 0, Xil_In32(COUNTS_REG), Xil_In32(DRIVE_STATUS_REG));
#else
    (void)encode_drive_word;
    send_drive_reply(sequence, 3, 0, 0);    /* this bitstream has no drive stage */
#endif
}

static void send_response(uint16_t sequence, uint16_t count,
                          uint8_t status_byte, uint32_t processing_us)
{
    put_u16(response, sequence);
    put_u16(response + 2, count);
    response[4] = status_byte;
    put_u32(response + 5, processing_us);
    const unsigned length = count == 0U ? RESPONSE_HEADER : RESPONSE_POINTS_OFFSET + 5U * count;
    put_u16(response + length, crc16(response, length));
    XUartPs_SendByte(UART_BASE, REQUEST_MAGIC_1);
    XUartPs_SendByte(UART_BASE, RESPONSE_MAGIC_2);
    for (unsigned i = 0; i < length + 2U; ++i) {
        XUartPs_SendByte(UART_BASE, response[i]);
    }
}

static int pl_command(uint32_t value, uint32_t *status)
{
    const uint32_t tag = (Xil_In32(STATUS_REG) ^ TAG_BIT) & TAG_BIT;
    Xil_Out32(COMMAND_REG, tag | value);
    const XTime deadline = current_ticks() + COUNTS_PER_SECOND / 10U;
    do {
        *status = Xil_In32(STATUS_REG);
        if ((*status & TAG_BIT) == tag) {
            return (*status & COMMAND_ERROR) == 0U;
        }
    } while (current_ticks() < deadline);
    return 0;
}

static int wait_pl_status(uint32_t mask)
{
    const XTime deadline = current_ticks() + COUNTS_PER_SECOND / 10U;
    while ((Xil_In32(STATUS_REG) & mask) == 0U) {
        if (current_ticks() >= deadline) {
            return 0;
        }
    }
    return 1;
}

static int process_scan(uint16_t count, uint16_t near_mm, uint8_t *guidance)
{
    uint32_t status;
    if (!pl_command(BEGIN_FRAME | near_mm, &status)) {
        return 0;
    }
    /* A complete batch fits in the output FIFO even before the PS starts draining it. */
    for (unsigned start = 0; start < count; start += FIFO_DEPTH) {
        const unsigned end = start + FIFO_DEPTH < count ? start + FIFO_DEPTH : count;
        for (unsigned i = start; i < end; ++i) {
            const uint8_t *point = request + REQUEST_HEADER + 4U * i;
            const uint16_t angle = get_u16(point);
            const uint16_t distance = get_u16(point + 2);
            const uint32_t encoded_angle = angle < 360U ? angle : 511U;
            if (!wait_pl_status(AVAILABLE_TO_PUSH)
                    || !pl_command((encoded_angle << 16) | distance, &status)) {
                return 0;
            }
        }
        for (unsigned i = start; i < end; ++i) {
            if (!wait_pl_status(AVAILABLE_TO_POP) || !pl_command(POP_RESULT, &status)) {
                return 0;
            }
            uint8_t *result = response + RESPONSE_POINTS_OFFSET + 5U * i;
            put_u32(result, Xil_In32(XY_REG));
            result[4] = (uint8_t)(status & 3U);
        }
    }
    if (!pl_command(END_FRAME, &status)) {
        return 0;
    }
    /* Capture the committed decision from the same acknowledgement as END_FRAME. */
    *guidance = (status & GUIDANCE_SUPPORTED) != 0U
        ? (uint8_t)(status & GUIDANCE_TELEMETRY_MASK) : 0U;
    for (unsigned index = 0; index < SCAN_STATS_BYTES / 4U; ++index) {
        if (!pl_command(READ_STAT | index, &status)) {
            return 0;
        }
        put_u32(response + RESPONSE_HEADER + 4U * index, Xil_In32(XY_REG));
    }
    return 1;
}

static int start_uart(void)
{
    static XUartPs uart;
    /* UART1 is the only UART enabled in the supplied Vivado design. */
    XUartPs_Config *config = XUartPs_LookupConfig(XPAR_XUARTPS_0_DEVICE_ID);
    if (config == NULL || config->BaseAddress != UART_BASE) {
        return 0;
    }
    if (XUartPs_CfgInitialize(&uart, config, UART_BASE) != XST_SUCCESS) {
        return 0;
    }
    return XUartPs_SetBaudRate(&uart, UART_BAUD) == XST_SUCCESS;
}

int main(void)
{
    if (!start_uart()) {
        return 1;
    }
    if ((Xil_In32(STATUS_REG) & UINT32_C(0x00FF0000)) != UINT32_C(0x00A20000)) {
        xil_printf("Incorrect FPGA image. Program the bitstream from this build.\r\n");
        return 1;
    }
    XTime_SetTime(0);
#ifdef XPAR_DRIVE_IO_BASEADDR
    Xil_Out32(DRIVE_REG, 0);            /* motors disarmed at boot */
    drive_heartbeat = 0;
    drive_present = (Xil_In32(DRIVE_STATUS_REG) >> 28) == DRIVE_BLOCK_ID;
    xil_printf("ECE 520 LiDAR rover ready at 115200 baud. Drive stage %s.\r\n",
               drive_present ? "found" : "MISSING");
#else
    xil_printf("ECE 520 pipelined LiDAR processor ready at 115200 baud.\r\n");
#endif

    for (;;) {
        if (wait_for_request() == DRIVE_MAGIC) {
            handle_drive_request();
            continue;
        }
        const XTime deadline = current_ticks() + COUNTS_PER_SECOND;
        if (!read_uart(request, REQUEST_HEADER, deadline)) {
            continue;
        }
        const uint16_t count = get_u16(request);
        const uint16_t sequence = get_u16(request + 2);
        const uint16_t threshold_field = get_u16(request + 4);
        const uint16_t near_mm = threshold_field & UINT16_C(0x7FFF);
        if (count == 0U || count > MAX_POINTS) {
            send_response(sequence, 0, 1, 0);
            continue;
        }
        const unsigned length = REQUEST_HEADER + 4U * count;
        if (!read_uart(request + REQUEST_HEADER, 4U * count + 2U, deadline)) {
            continue;
        }
        if (crc16(request, length) != get_u16(request + length)) {
            send_response(sequence, 0, 2, 0);
            continue;
        }
        if (near_mm < 100U || near_mm > 12000U) {
            send_response(sequence, 0, 1, 0);
            continue;
        }
        const XTime start = current_ticks();
        uint8_t guidance;
        if (!process_scan(count, near_mm, &guidance)) {
            uint32_t ignored_status;
            (void)pl_command(ABORT_FRAME, &ignored_status);
            send_response(sequence, 0, 3, 0);
            continue;
        }
        const XTime elapsed = current_ticks() - start;
        const uint32_t processing_us =
            (uint32_t)((elapsed * UINT64_C(1000000)) / COUNTS_PER_SECOND);
        const uint8_t reply_status = (threshold_field & REQUEST_GUIDANCE) != 0U ? guidance : 0U;
        send_response(sequence, count, reply_status, processing_us);
    }
}
