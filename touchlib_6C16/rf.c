/**
 * @file rf_receiver.c
 * @brief RF Receiver Module Implementation
 * @details Decodes 315/433MHz RF signals with Manchester/PWM encoding
 */

 #include "rf_receiver.h"
 #include "SYSCFG.h"
 #include "FT62FCCx.h"
 
 #define uchar unsigned char
 #define uint  unsigned int
 #define ulong unsigned long
 
 // ============================================================================
 // PUBLIC VARIABLES
 // ============================================================================
 volatile unsigned char RF_Flag = 0;
 volatile unsigned long code = 0;
 unsigned long current_rf_code = 0;
 uint32_t rf_code_start_time = 0;
 unsigned char rf_code_processed = 0;
 
 // ============================================================================
 // INTERNAL VARIABLES
 // ============================================================================
 volatile uint pulse_width = 0;
 volatile uint start_time = 0;
 volatile uchar rf_bit_count = 0;
 volatile uchar rf_byte_count = 0;
 volatile uchar rf_byte = 0;
 volatile uchar rf_message[MAX_BYTES];
 volatile uchar started = 0;
 volatile uint gap_time = 0;
 volatile uint bit_time1 = 0;
 volatile uint bit_time2 = 0;
 volatile uchar invert_flag = 0;
 volatile uchar msg_complete = 0;
 volatile uint timer_count = 0;
 
 // ============================================================================
 // PUBLIC FUNCTIONS
 // ============================================================================
 
 /**
  * @brief Initialize RF receiver module
  */
 void RF_Init(void) {
     // Initialize RF variables
     RF_ClearMessageBuffer();
     msg_complete = 0;
     started = 0;
     code = 0;
     current_rf_code = 0;
     rf_code_start_time = 0;
     rf_code_processed = 0;
     RF_Flag = 0;
 }
 
 /**
  * @brief Clear RF message buffer and reset counters
  */
 void RF_ClearMessageBuffer(void) {
     uchar i;
     for (i = 0; i < MAX_BYTES; i++) {
         rf_message[i] = 0;
     }
     rf_bit_count = 8;
     rf_byte_count = 0;
     bit_time1 = 0;
     bit_time2 = 0;
     invert_flag = 0;
 }
 
 /**
  * @brief Process received RF message and extract code
  * @return 1 if valid message processed, 0 otherwise
  */
 uchar RF_ProcessReceivedMessage(void) {
     uchar i;
     
     // Check if message is complete and valid length
     if ((msg_complete) && (rf_byte_count >= MIN_BYTES) && (rf_byte_count <= MAX_BYTES)) {
         // Invert bits if encoding requires it
         if (invert_flag) {
             for (i = 0; i < rf_byte_count; i++) {
                 rf_message[i] = ~rf_message[i];
             }
         }
         
         // Extract code from message bytes (up to 32 bits)
         code = 0;
         for (i = 0; i < rf_byte_count && i < 4; i++) {
             code = (code << 8) | rf_message[i];
         }
         
         msg_complete = 0;
         return 1;
     }
     return 0;
 }
 
 /**
  * @brief RF interrupt handler - decodes RF pulses
  * @note Called from main ISR when PAIF && PAIE is true
  */
 void RF_ISR_Handler(void) {
     volatile uchar dummy = PORTA;  // Read to clear mismatch
     PAIF = 0;
     
     // Falling edge detected - start timing pulse
     if (!(RFIO)) {
         start_time = timer_count;
     } 
     // Rising edge detected - measure pulse width
     else {
         if (start_time != 0) {
             pulse_width = timer_count - start_time;
             start_time = 0;
             
             // Check if pulse width is within valid range
             if (pulse_width < MAX_GAP_TIME) {
                 
                 // Process bit if message reception has started
                 if (started) {
                     
                     // Check if pulse is a bit duration
                     if ((pulse_width > MIN_BIT_TIME) && (pulse_width < MAX_BIT_TIME)) {
                         
                         // Store first bit timing reference
                         if (bit_time1 == 0) {
                             bit_time1 = pulse_width;
                         }
                         
                         // Check if pulse matches bit_time1 (represents logic 1)
                         if ((pulse_width > (bit_time1 - UNCERTAINTY)) &&
                             (pulse_width < (bit_time1 + UNCERTAINTY))) {
                             
                             rf_bit_count--;
                             rf_message[rf_byte_count] |= (1 << rf_bit_count);
                             
                             // Byte complete
                             if (rf_bit_count == 0) {
                                 rf_byte_count++;
                                 rf_bit_count = 8;
                                 if (rf_byte_count >= MAX_BYTES) {
                                     started = 0;
                                 }
                             }
                         } 
                         // Different pulse width (represents logic 0)
                         else {
                             rf_bit_count--;
                             
                             // Byte complete
                             if (rf_bit_count == 0) {
                                 rf_byte_count++;
                                 rf_bit_count = 8;
                                 if (rf_byte_count >= MAX_BYTES) {
                                     started = 0;
                                 }
                             }
                             
                             // Store second bit timing and check if inversion needed
                             if (bit_time2 == 0) {
                                 bit_time2 = pulse_width;
                                 if (bit_time1 > bit_time2) {
                                     invert_flag = 1;
                                 }
                             }
                         }
                     } 
                     // Pulse is too long - gap detected, message complete
                     else {
                         if (pulse_width > MIN_GAP_TIME) {
                             msg_complete = 1;
                         }
                         started = 0;
                     }
                 } 
                 // Not started - check for start of new message
                 else if (pulse_width > MIN_GAP_TIME) {
                     started = 1;
                     RF_ClearMessageBuffer();
                     gap_time = pulse_width;
                 }
             } 
             // Pulse too long - reset receiver
             else {
                 started = 0;
             }
         }
     }
 }