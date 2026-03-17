//// --- UART1 functions with direct MSCON1 bank switching ---
//#include "comm.h"
//void UART1_Init(void) {
//    STATUS = (STATUS & 0xCF) | 0x40;
//    OSCCON |= 0x70; // 16 MHz
//    OSCCON |= 0x01; // internal clock
//    UR1CR1 &= ~(1 << 0); // disable UART1
//    // PC5/PC6 digital I/O
//    STATUS = (STATUS & 0xCF) | 0x80; // Bank 2
//    ANSEL1 &= ~(1 << 5); // PC5 digital
//    ANSEL1 &= ~(1 << 6); // PC6 digital
//    // PC5 (TX1) output, PC6 (RX1) input
//    STATUS = (STATUS & 0xCF) | 0x40; // Bank 1
//    TRISC &= ~(1 << 5); // PC5 output
//    TRISC |= (1 << 6);  // PC6 input
//    // Pin mapping
//    STATUS = (STATUS & 0xCF) | 0x40; // Bank 1
//    MSCON1 |= 0x02;                  // AUXPGE=1, Bank 5
//    COMAF2 &= ~(1 << 7);       // UR1SW=0
//    COMAF2 |= (1 << 4);        // TX1PO=10 (PC5)
//    COMAF2 &= ~(1 << 3);
//    COMAF2 |= (1 << 1);        // RX1PO=10 (PC6)
//    COMAF2 &= ~(1 << 0);
//    MSCON1 &= 0xFD;            // AUXPGE=0
//    STATUS = (STATUS & 0xCF) | 0x40; // Bank 1
//    // 8N1 configuration
//    UR1CR1 = 0x06;
//    UR1CR2 = 0x00;
//    UR1BRRL = 0x68;      // 9600 baud @ 16MHz
//    // Enable TX, RX, UART1
//    UR1CR1 |= (1 << 1);
//    UR1CR1 |= (1 << 2);
//    UR1CR1 |= (1 << 0);
//}
//// Blocking transmit
//void UART1_Transmit(unsigned char data) {
//    STATUS = (STATUS & 0xCF) | 0x40;
//    while (!(UR1STAT & (1 << 0))); // wait for TX buffer empty
//    UR1DATL = data;
//}
//// Blocking receive
//unsigned char UART1_Receive(void) {
//    STATUS = (STATUS & 0xCF) | 0x40;
//    while (!(UR1STAT & (1 << 1))); // wait for data received
//    return UR1DATL;
//}
//// Non-blocking receive
//unsigned char UART1_Receive_NonBlocking(void) {
//    STATUS = (STATUS & 0xCF) | 0x40;
//    if (UR1STAT & (1 << 1))
//        return UR1DATL;
//    return 0;
//}
//// Transmit string
//void UART1_TransmitString(const char* str) {
//    while (*str) {
//        UART1_Transmit(*str++);
//    }
//}

#include "comm.h"

// ========================================================
// UART Initialization
// UART0: RX=PC1, TX=PC2
// UART1: RX=PC6, TX=PC5   ? mapped via COMAF2
// Baudrate: 9600, 8N1
// ========================================================
void UART_Init(uint8_t uart) {
    if (uart == UART0) {
        // --- Pin setup (PB3 = TX, PB2 = RX) ---
        TRISB &= ~(1 << 3);  // PB3 = TX output
        TRISB |=  (1 << 2);  // PB2 = RX input

        MSCON1 |= 0x02;      // access bank4-7
        WPUB |=  (1 << 2);   // enable pull-up on PB2 (RX)
        WPUB &= ~(1 << 3);   // ensure PB3 (TX) no pull-up
        MSCON1 &= ~0x02;     // back to bank0-3

        PORTB &= ~(1 << 3);  // force TX low

        // --- UART0 registers ---
        UR0CR1  = 0b00000110; // 8N1
        UR0CR2  = 0x00;       // no interrupts (polling mode)
        UR0BRRL = 104;        // 9600 baud @ 16MHz
        UR0EN   = 1;          // enable UART0

        // --- COMAF1: select PB3 for TX0 and PB2 for RX0 ---
        // TX0PO[2:0] = 101 -> PB3
        // RX0PO[2:0] = 101 -> PB2
        MSCON1 |= 0x02;               // access COMAF1 (bank4-7)
        COMAF1 &= ~((0b111 << 3) | 0b111); // clear TX0PO[2:0], RX0PO[2:0]
        COMAF1 |= (0b101 << 3) | (0b101);  // set TX0=PB3, RX0=PB2
        MSCON1 &= ~0x02;              // back to bank0-3
    }
    else if (uart == UART1) {
        // --- Pin setup (PC7 = TX, PC6 = RX) ---
        TRISC &= ~(1 << 7);  // PC7 = TX output
        TRISC |=  (1 << 6);  // PC6 = RX input

        MSCON1 |= 0x02;      // access bank4-7
        WPUC  |= (1 << 6);   // enable pull-up on PC6 (RX)
        WPUC  &= ~(1 << 7);  // ensure PC7 (TX) no pull-up
        MSCON1 &= ~0x02;     // back to bank0-3

        PORTC &= ~(1 << 7);  // force TX low

        // --- COMAF2: select PC7 for TX1 and PC6 for RX1 (UR1SW = 0 default) ---
        // TX1PO[1:0] = 00 -> PC7
        // RX1PO[1:0] = 10 -> PC6
        MSCON1 |= 0x02;               // access COMAF2 (bank4-7)
        COMAF2 &= ~((0b11 << 3) | 0b11); // clear TX1PO[1:0], RX1PO[1:0]
        COMAF2 |= (0b00 << 3) | (0b10);  // TX1PO=00 (PC7), RX1PO=10 (PC6)
        MSCON1 &= ~0x02;              // back to bank0-3

        // --- UART1 registers ---
        UR1CR1  = 0b00000110; // 8N1
        UR1CR2  = 0x02;       // no interrupts (polling mode)
        UR1BRRL = 104;        // 9600 baud @ 16MHz
        UR1EN   = 1;          // enable UART1
    }
}


// ========================================================
// Transmit one byte
// ========================================================
void UART_Transmit(uint8_t uart , uint8_t data) {
    if (uart == UART0) {
        while (!UR0TXEF);   // wait until TX buffer empty
        UR0DATL = data;
    } 
    else if (uart == UART1) {
        while (!UR1TXEF);
        UR1DATL = data;
    }
}

// ========================================================
// Transmit a string
// ========================================================
void UART_SendString(uint8_t uart, const char *s) {
    while (*s) {
        UART_Transmit(uart, *s++);
    }
}

// ========================================================
// Blocking receive
// ========================================================
uint8_t UART_Receive(uint8_t uart) {
    if (uart == UART0) {
        while (!UR0RXNEF);
        return UR0DATL;
    } 
    else {
        while (!UR1RXNEF);
        return UR1DATL;
    }
}

// ========================================================
// Non-blocking receive
// ========================================================
uint8_t UART_ReceiveNonBlocking(uint8_t uart) {
    if (uart == UART0) {
        if (UR0RXNEF) return UR0DATL;
    } 
    else {
        if (UR1RXNEF) return UR1DATL;
    }
    return 0;
}
