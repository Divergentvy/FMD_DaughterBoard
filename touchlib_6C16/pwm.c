#include "pwm.h"
#include "FT62FCCX.h"
//void PWM3_BuzzerMode_Init(void)
//{
//	TRISA &= ~(1 << 6);
//    ANSEL1 &= ~(1 << 6);
//    T2CON1 |= (1 << 3);
//    T2CON1 &= ~0x07;
//    T2CON0 &= ~0x03;
//    T2CON0 |= (1 << 0);
//    T2CON0 |= (1 << 2);
//    
//}

void PWM3_BuzzerMode_Init(void)
{
    TRISA &= ~(1 << 6);     // Set PA6 as output
    ANSEL1 &= ~(1 << 6);    // Disable analog function on PA6
    
    // Configure Timer2
    T2CON1 |= (1 << 3);     // P1BZM = 1, Enable Buzzer Mode (50% duty cycle)
    T2CON1 &= ~0x07;        // Clear T2CKSRC bits
    T2CON0 &= ~0x03;        // Clear T2CKPS bits  
    T2CON0 |= (1 << 0);     // Set prescaler
    T2CON0 |= (1 << 2);     // TMR2ON = 1, Enable Timer2
    
    // CRITICAL: Enable PWM3 output to PA6
  //  P1OE0 |= (1 << 7);      // P1C0OE = 1, Enable PWM3 (P1C0) output
}

void PWM3_BuzzerMode_SetFreq(uint16_t pr2)
{
    PR2H = (pr2 >> 8) & 0xFF;
    PR2L = pr2 & 0xFF;
}
void PWM3_SetFreq_3100Hz(void) 	{ PWM3_BuzzerMode_SetFreq(634);  }
void PWM3_SetFreq_2400Hz(void) 	{ PWM3_BuzzerMode_SetFreq(832);  }
void PWM3_SetFreq_1900Hz(void) 	{ PWM3_BuzzerMode_SetFreq(1051); }
void PWM3_SetFreq_1600Hz(void) 	{ PWM3_BuzzerMode_SetFreq(1249); }
void PWM3_SetFreq_38100Hz(void)	{ PWM3_BuzzerMode_SetFreq(25); 	 }

//#include "pwm.h"
//#include "FT62FCCX.h"
//// -----------------------------
//// Initialize PWM3 buzzer on PA6 (P1C0) + IR carrier on PA5 (P1B0)
//// -----------------------------
//void PWM3_BuzzerMode_Init(void)
//{
//    // PA6 = AN14 / P1C0
//    TRISA &= ~(1 << 6);          // output
//    ANSEL1 &= ~(1 << (14 - 8));  // disable analog
//    // PA5 = AN23 / P1B0
//    TRISA &= ~(1 << 5);          // output
//    ANSEL2 &= ~(1 << (23 - 16)); // disable analog
//    // Enable outputs
//    P1OE0 |= (1 << 7);           // P1C0OE=1 (PA6 buzzer)
//    P1OE0 |= (1 << 6);           // P1B0OE=1 (PA5 carrier)
//    // Active high polarity
//    P1POL0 &= ~(1 << 7);
//	P1POL0 |= (1 << 7); 
//    // Timer2: clock=HIRC(16 MHz), prescaler=1
//    T2CON1 &= ~0x07;
//    T2CON1 |= (1 << 2);          // T2CKSRC=100 (HIRC)
//    T2CON0 &= ~0x03;             // prescaler=1
//    // Initial period PR2=419 ? ~38.1 kHz
//    PR2H = (419 >> 8) & 0xFF;    // 0x01
//    PR2L = 419 & 0xFF;           // 0xA3
//    // Duty for PA5 carrier ˜50%: P1BDT=210
//    P1BDTH = 0x00;
//    P1BDTL = 0xD2;
//    
//    P1CDTH = 0x00;
//	P1CDTL = 0xD2;
//    // Start Timer2
//    T2CON0 |= (1 << 2);
//}
//// -----------------------------
//// Buzzer frequency setters (set PR2 directly)
//// Timer2 is shared ? PR2 controls both PA5 & PA6 frequency
//// -----------------------------
//void PWM3_SetFreq_3100Hz(void) {
//    // pr2 = (16MHz / 3100) -1 ˜ 5150
//    P1OE0 |= (1 << 7);
//    P1OE0 &= ~(1 << 6);
//    PR2H = (5150 >> 8) & 0xFF;   // 0x14
//    PR2L = 5150 & 0xFF;          // 0x1E
//}
//void PWM3_SetFreq_2400Hz(void) {
//    // pr2 = (16MHz / 2400) -1 ˜ 6665
//    P1OE0 |= (1 << 7);
//    P1OE0 &= ~(1 << 6);
//    PR2H = (6665 >> 8) & 0xFF;   // 0x1A
//    PR2L = 6665 & 0xFF;          // 0x09
//}
//void PWM3_SetFreq_1900Hz(void) {
//    // pr2 = (16MHz / 1900) -1 ˜ 8420
//    P1OE0 |= (1 << 7);
//    P1OE0 &= ~(1 << 6);
//    PR2H = (8420 >> 8) & 0xFF;   // 0x20
//    PR2L = 8420 & 0xFF;          // 0xE4
//}
//void PWM3_SetFreq_1600Hz(void) {
//    // pr2 = (16MHz / 1600) -1 ˜ 9999
//    P1OE0 |= (1 << 7);
//    P1OE0 &= ~(1 << 6);
//    PR2H = (9999 >> 8) & 0xFF;   // 0x27
//    PR2L = 9999 & 0xFF;          // 0x0F
//}
//// -----------------------------
//// Restore PR2 to 38.1 kHz carrier (~419)
//// -----------------------------
//void PWM3_SetFreq_38100Hz(void) {
//P1OE0 &= ~(1 << 7);
//P1OE0 |= (1 << 6);
//    PR2H = (419 >> 8) & 0xFF;    // 0x01
//    PR2L = 419 & 0xFF;           // 0xA3
//}
