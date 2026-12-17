#include <stdint.h>
#define XST_SUCCESS 0
#define XUARTPS_FIFO_OFFSET 0x30
typedef struct { uint32_t BaseAddress; } XUartPs_Config;
typedef struct { int dummy; } XUartPs;
XUartPs_Config *XUartPs_LookupConfig(int id);
int XUartPs_CfgInitialize(XUartPs *u, XUartPs_Config *c, uint32_t base);
int XUartPs_SetBaudRate(XUartPs *u, uint32_t baud);
int XUartPs_IsReceiveData(uint32_t base);
uint32_t XUartPs_ReadReg(uint32_t base, uint32_t offset);
uint8_t XUartPs_RecvByte(uint32_t base);
void XUartPs_SendByte(uint32_t base, uint8_t byte);
