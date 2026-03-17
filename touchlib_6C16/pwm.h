//#ifndef PWM3_BUZZER_H
//#define PWM3_BUZZER_H
//#include <stdint.h>
//void PWM3_BuzzerMode_Init(void);
//void PWM3_BuzzerMode_SetFreq(uint16_t pr2);
//void PWM3_SetFreq_3100Hz(void);
//void PWM3_SetFreq_2400Hz(void);
//void PWM3_SetFreq_1900Hz(void);
//void PWM3_SetFreq_1600Hz(void);
//#endif // PWM3_BUZZER_H


#ifndef PWM_H
#define PWM_H

#include "stdint.h"

// -----------------------------
// Init: PA6 buzzer (P1C0) + PA5 IR carrier (P1B0)
// -----------------------------
void PWM3_BuzzerMode_Init(void);

// -----------------------------
// Buzzer frequency setters
// These directly write PR2 for Timer2 (shared with PA5 carrier)
// -----------------------------
void PWM3_SetFreq_3100Hz(void);
void PWM3_SetFreq_2400Hz(void);
void PWM3_SetFreq_1900Hz(void);
void PWM3_SetFreq_1600Hz(void);

// -----------------------------
// Restore Timer2 period back to ~38.1 kHz carrier (PA5)
// -----------------------------
void PWM3_SetFreq_38100Hz(void);

#endif
