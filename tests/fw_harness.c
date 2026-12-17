/* Host harness: runs the real main.c with stdin/stdout as the Zybo UART and a
   behavioural model of the AXI GPIO registers. */
#include <stdarg.h>
#include <stdio.h>
#include <stdlib.h>
#include "xil_io.h"
#include "xtime_l.h"
#include "xuartps.h"

static uint32_t drive_word;
static XTime now;

uint32_t Xil_In32(uintptr_t a) {
    if (a == 0x41210000U) return 0x00A20000U;          /* LiDAR image ID */
    if (a == 0x41220008U) return 0xFFFE0007U;           /* right -2, left +7 */
    if (a == 0x41230000U) {
        uint32_t s = 0xD0000000U | (drive_word & 0xFFFFU) | (drive_word & 0x30000U);
        if (drive_word & 0x40000U) s |= 1U << 18;
        s |= (drive_word & 0x80000U) << 4;              /* auto -> bit 23 */
        return s;
    }
    return 0;
}
void Xil_Out32(uintptr_t a, uint32_t v) {
    if (a == 0x41220000U) {
        drive_word = v;
        fprintf(stderr, "DRIVE_WORD %08X\n", v);
    }
}
void xil_printf(const char *f, ...) { va_list ap; va_start(ap, f); vfprintf(stderr, f, ap); va_end(ap); }
void XTime_GetTime(XTime *t) { now += 10; *t = now; }
void XTime_SetTime(XTime t) { now = t; }
static XUartPs_Config cfg = { 0xE0001000U };
XUartPs_Config *XUartPs_LookupConfig(int id) { (void)id; return &cfg; }
int XUartPs_CfgInitialize(XUartPs *u, XUartPs_Config *c, uint32_t b) { (void)u; (void)c; (void)b; return 0; }
int XUartPs_SetBaudRate(XUartPs *u, uint32_t b) { (void)u; (void)b; return 0; }
int XUartPs_IsReceiveData(uint32_t b) { (void)b; int c = getchar(); if (c == EOF) exit(0); ungetc(c, stdin); return 1; }
uint32_t XUartPs_ReadReg(uint32_t b, uint32_t o) { (void)b; (void)o; int c = getchar(); if (c == EOF) exit(0); return (uint32_t)c; }
uint8_t XUartPs_RecvByte(uint32_t b) { (void)b; int c = getchar(); if (c == EOF) exit(0); return (uint8_t)c; }
void XUartPs_SendByte(uint32_t b, uint8_t v) { (void)b; putchar(v); fflush(stdout); }
