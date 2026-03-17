#include "FT62FCCX.h"
#include "SYSCFG.h"
#ifndef CONFIG_H
#define CONFIG_H

// ================== Relay pin config ==================
#define RELAY1_PIN_PORT PORTC
#define RELAY1_PIN_TRIS TRISC
#define RELAY1_PIN_BIT  2
#define RELAY1_ON()  RELAY1_PIN_PORT |=  (1 << RELAY1_PIN_BIT)
#define RELAY1_OFF() RELAY1_PIN_PORT &= ~(1 << RELAY1_PIN_BIT)

#define RELAY2_PIN_PORT PORTA
#define RELAY2_PIN_TRIS TRISA
#define RELAY2_PIN_BIT  7
#define RELAY2_ON()  RELAY2_PIN_PORT |=  (1 << RELAY2_PIN_BIT)
#define RELAY2_OFF() RELAY2_PIN_PORT &= ~(1 << RELAY2_PIN_BIT)

// ================== RF pin config ==================
#define RF_PIN_PORT PORTA
#define RF_PIN_TRIS TRISA
#define RF_PIN_BIT  5
#define RF_ON()  RF_PIN_PORT |=  (1 << RF_PIN_BIT)
#define RF_OFF() RF_PIN_PORT &= ~(1 << RF_PIN_BIT)

// ================== Buzzer pin config ==================
#define BUZZER_PIN_PORT PORTA
#define BUZZER_PIN_TRIS TRISA
#define BUZZER_PIN_BIT  6
#define BUZZER_ON()  BUZZER_PIN_PORT |=  (1 << BUZZER_PIN_BIT)
#define BUZZER_OFF() BUZZER_PIN_PORT &= ~(1 << BUZZER_PIN_BIT)

// ================== Speed input pins (digital, active HIGH) ==================
// All three LOW simultaneously = enter pairing mode
#define SPEED1_PIN_PORT PORTB
#define SPEED1_PIN_TRIS TRISB
#define SPEED1_PIN_BIT  0
#define READ_SPEED1()   ((SPEED1_PIN_PORT >> SPEED1_PIN_BIT) & 0x01)

#define SPEED2_PIN_PORT PORTB
#define SPEED2_PIN_TRIS TRISB
#define SPEED2_PIN_BIT  1
#define READ_SPEED2()   ((SPEED2_PIN_PORT >> SPEED2_PIN_BIT) & 0x01)

#define SPEED3_PIN_PORT PORTB
#define SPEED3_PIN_TRIS TRISB
#define SPEED3_PIN_BIT  2
#define READ_SPEED3()   ((SPEED3_PIN_PORT >> SPEED3_PIN_BIT) & 0x01)

// Pairing condition: all three speed inputs LOW
#define ALL_SPEED_PINS_LOW()  (!READ_SPEED1() && !READ_SPEED2() && !READ_SPEED3())

// Set all speed pins as inputs
#define SPEED_PINS_INPUT() do { \
    SPEED1_PIN_TRIS |= (1 << SPEED1_PIN_BIT); \
    SPEED2_PIN_TRIS |= (1 << SPEED2_PIN_BIT); \
    SPEED3_PIN_TRIS |= (1 << SPEED3_PIN_BIT); \
} while(0)

#endif