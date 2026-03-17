#ifndef COMM_H
#define COMM_H

#include "SYSCFG.h"
#include <stdint.h>

// ==================== UART IDs ====================
#define UART0   0
#define UART1   1

// ==================== API ====================
void UART_Init(uint8_t uart);                      // Initialize UART0 or UART1 (9600 baud, 8N1)
void UART_Transmit(uint8_t uart, uint8_t data);    // Send one byte
void UART_SendString(uint8_t uart, const char *s); // Send a string
uint8_t UART_Receive(uint8_t uart);                // Blocking receive
uint8_t UART_ReceiveNonBlocking(uint8_t uart);     // Non-blocking receive (0 if no data)

#endif
