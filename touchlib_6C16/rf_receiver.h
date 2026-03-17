#ifndef RF_RECEIVER_H
#define RF_RECEIVER_H

#include <stdint.h>

#define RFIO PA5

#define MAX_CHANGES   40
#define MIN_GAP_TIME  300
#define MAX_GAP_TIME  1600
#define MIN_BIT_TIME  10
#define MAX_BIT_TIME  150
#define UNCERTAINTY   20
#define MIN_BYTES     3
#define MAX_BYTES     5
#define RF_CODE_TIMEOUT_MS 300

extern volatile unsigned char RF_Flag;
extern volatile unsigned long code;
extern unsigned long current_rf_code;
extern uint32_t rf_code_start_time;
extern unsigned char rf_code_processed;

extern volatile unsigned int pulse_width;
extern volatile unsigned int start_time;
extern volatile unsigned char rf_bit_count;
extern volatile unsigned char rf_byte_count;
extern volatile unsigned char rf_byte;
extern volatile unsigned char rf_message[MAX_BYTES];
extern volatile unsigned char started;
extern volatile unsigned int gap_time;
extern volatile unsigned int bit_time1;
extern volatile unsigned int bit_time2;
extern volatile unsigned char invert_flag;
extern volatile unsigned char msg_complete;
extern volatile unsigned int timer_count;

void RF_Init(void);
void RF_ClearMessageBuffer(void);
unsigned char RF_ProcessReceivedMessage(void);
void RF_ISR_Handler(void);

#endif
