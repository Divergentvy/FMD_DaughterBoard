// =============================================================================
// main.c
//
// Dual-input motor controller: RF remote + physical speed knob.
//
// Architecture
// ------------
//   rf_decode_input()     -- reads RF messages, writes rf_* intent vars only
//   knob_decode_input()   -- reads physical pins, writes knob_* intent vars only
//   apply_motor_command() -- THE ONLY function that calls UART_Transmit().
//                            Compares pending intent against actual_* vars,
//                            sends only what changed.
//
// Relay behaviour
// ---------------
//   Relays are POWER-GATED — they only operate while the motor is running.
//   RF_BTN_RELAY1_TOGGLE / RF_BTN_RELAY2_TOGGLE toggle ON<->OFF only when
//   the motor is powered ON (rf_running == 1).  Pressing a relay button
//   while powered OFF is silently ignored.
//   When the motor is stopped (via RF power button, knob to 000, or master
//   CMD_STOP), BOTH relays are forced OFF immediately.
//
// Pre-pairing lockout
// -------------------
//   Until is_paired == 1, rf_decode_input() accepts ONLY the PAIR button.
//   All other buttons are silently discarded.
//   After pairing (or on boot if already paired from EEPROM), all buttons
//   work immediately including relay toggles and speed.
//
// Override model
// --------------
//   After any RF or UART command, knob_override_active is set.
//   While active, knob_decode_input() silently waits until the knob
//   physically moves to a new position before acting again.
//   Only a real mechanical rotation clears the override.
// =============================================================================

#include "SYSCFG.h"
#include "config.h"
#include "pwm.h"
#include "touch.h"
#include "comm.h"
#include "FT62FCCX.h"
#include "rf_receiver.h"
#include <stdint.h>

// ---------------------------------------------------------------------------
// Compiler / type helpers
// ---------------------------------------------------------------------------
#define INLINE          __inline
#define STACK_OPTIMIZE

#define uchar           unsigned char
#define uint            unsigned int
#define ulong           unsigned long

// ---------------------------------------------------------------------------
// Timing
// ---------------------------------------------------------------------------
#define RF_DEBOUNCE_MS          200
#define PAIRING_LONG_PRESS_MS   2000
#define PAIRING_TIMEOUT_MS      30000
#define FACTORY_RESET_MS        5000

// ---------------------------------------------------------------------------
// EEPROM
// ---------------------------------------------------------------------------
#define EEPROM_PAIRED_FLAG_ADDR 0x00
#define EEPROM_REMOTE_ID_ADDR   0x01
#define PAIRED_MAGIC            0xA5

// ---------------------------------------------------------------------------
// UART1 RX buffer
// ---------------------------------------------------------------------------
#define UART_BUFFER_SIZE        10

// ---------------------------------------------------------------------------
// UART command codes
// ---------------------------------------------------------------------------
#define CMD_START       0x4D    // 'M'
#define CMD_STOP        0x4F    // 'O'
#define CMD_RELAY1_ON   0x61    // 'a'
#define CMD_RELAY1_OFF  0x62    // 'b'
#define CMD_RELAY2_ON   0x63    // 'c'
#define CMD_RELAY2_OFF  0x64    // 'd'
#define CMD_SPEED_1     0x31    // '1'
#define CMD_SPEED_2     0x32    // '2'
#define CMD_SPEED_3     0x33    // '3'

// ---------------------------------------------------------------------------
// RF button data fields (lower 12 bits of RF code)
// ---------------------------------------------------------------------------
#define RF_BTN_START            0xC01
#define RF_BTN_RELAY1_TOGGLE    0xC04
#define RF_BTN_RELAY2_TOGGLE    0xC06
#define RF_BTN_SPEED_LOW        0xC09
#define RF_BTN_SPEED_HIGH       0xC0D
#define RF_BTN_PAIR             0xC08

// ---------------------------------------------------------------------------
// Speed pins  (one-hot: SPEED1=PB0, SPEED2=PB1, SPEED3=PB2)
// ---------------------------------------------------------------------------
#define SPEED1_PIN_PORT PORTB
#define SPEED1_PIN_TRIS TRISB
#define SPEED1_PIN_BIT  6
#define READ_SPEED1()   ((SPEED1_PIN_PORT >> SPEED1_PIN_BIT) & 0x01)

#define SPEED2_PIN_PORT PORTC
#define SPEED2_PIN_TRIS TRISC
#define SPEED2_PIN_BIT  1
#define READ_SPEED2()   ((SPEED2_PIN_PORT >> SPEED2_PIN_BIT) & 0x01)

#define SPEED3_PIN_PORT PORTC
#define SPEED3_PIN_TRIS TRISC
#define SPEED3_PIN_BIT  5
#define READ_SPEED3()   ((SPEED3_PIN_PORT >> SPEED3_PIN_BIT) & 0x01)

// ---------------------------------------------------------------------------
// Pairing states
// ---------------------------------------------------------------------------
#define PAIRING_STATE_IDLE      0
#define PAIRING_STATE_DETECTING 1
#define PAIRING_STATE_ACTIVE    2

// ---------------------------------------------------------------------------
// Output-pin direction macros
// ---------------------------------------------------------------------------
#define RELAY1_PIN_OUTPUT()  (RELAY1_PIN_TRIS &= ~(1 << RELAY1_PIN_BIT))
#define RELAY2_PIN_OUTPUT()  (RELAY2_PIN_TRIS &= ~(1 << RELAY2_PIN_BIT))
#define BUZZER_PIN_OUTPUT()  (BUZZER_PIN_TRIS &= ~(1 << BUZZER_PIN_BIT))

// ===========================================================================
// Global state — timing / ISR
// ===========================================================================
volatile uint32_t milliseconds   = 0;
volatile uchar    tick_count     = 0;
volatile uint     timer_count    = 0;

// UART1 RX
volatile uchar uart1_rx_buffer[UART_BUFFER_SIZE];
volatile uchar uart1_rx_index   = 0;
volatile uchar uart1_data_ready = 0;
volatile uchar uart1_last_byte  = 0;

// ===========================================================================
// actual_* — last state confirmed sent over UART to the motor controller.
//            apply_motor_command() is the ONLY writer of these variables.
// ===========================================================================
uchar actual_running = 0;   // 0=stopped  1=running
uchar actual_speed   = 3;   // 1 / 2 / 3
uchar actual_relay1  = 0;   // 0=off  1=on
uchar actual_relay2  = 0;   // 0=off  1=on

// ===========================================================================
// rf_* — intent variables written EXCLUSIVELY by rf_decode_input()
// ===========================================================================
uchar rf_running = 0;
uchar rf_speed   = 3;
uchar rf_relay1  = 0;
uchar rf_relay2  = 0;
uchar rf_dirty   = 0;   // 1 = intent changed and not yet applied

// ===========================================================================
// knob_* — intent variables written EXCLUSIVELY by knob_decode_input()
// ===========================================================================
uchar knob_running = 0;
uchar knob_speed   = 3;
uchar knob_relay1  = 0;
uchar knob_relay2  = 0;
uchar knob_dirty   = 0;

// ===========================================================================
// Hardware mirrors — kept in sync by apply_motor_command() / process_uart_rx()
// ===========================================================================
uchar relay1_state     = 0;
uchar relay2_state     = 0;
uchar start_stop_state = 0;   // legacy mirror of actual_running

// ===========================================================================
// RF debounce
// ===========================================================================
ulong    last_rf_code = 0;
uint32_t last_rf_time = 0;

// ===========================================================================
// Pairing
// ===========================================================================
uchar    pairing_state        = PAIRING_STATE_IDLE;
uint32_t pairing_detect_start = 0;
uint32_t pairing_mode_start   = 0;
ulong    paired_remote_id     = 0;
uchar    is_paired            = 0;

// ===========================================================================
// Factory reset
// ===========================================================================
uchar    factory_reset_check = 1;
uint32_t power_on_time       = 0;

// ===========================================================================
// Buzzer
// 0=IDLE  1=START  2=STOP  3=ACTION  4=PAIRING_ENTER  5=PAIRING_SUCCESS
// 6=PAIRING_TIMEOUT  7=FACTORY_RESET
// ===========================================================================
uchar    buzzer_state      = 0;
uchar    buzzer_step       = 0;
uint32_t buzzer_step_start = 0;

// ===========================================================================
// Knob shadow / override
//   last_pin_speed / last_pin_running : mirror of last decoded pin reading
//   knob_override_active              : set after any RF/UART command;
//                                       cleared only on genuine knob movement
// ===========================================================================
uchar last_pin_speed       = 0;
uchar last_pin_running     = 0;
uchar knob_override_active = 0;

uchar temp @ 0x70;

// ---------------------------------------------------------------------------
// Forward declarations
// ---------------------------------------------------------------------------
void read_current_pin_state(uchar *out_speed, uchar *out_running);
void apply_motor_command(uchar from_rf);
void seed_knob_shadow(void);

// ===========================================================================
// Utility
// ===========================================================================
INLINE uint32_t millis_fast(void) { return milliseconds; }

INLINE void DelayUs(uint time) { while (time--) { NOP(); } }

void DelayMs(uchar time) {
    uchar i, j;
    for (i = 0; i < time; i++)
        for (j = 0; j < 5; j++)
            DelayUs(197);
}

// ===========================================================================
// EEPROM
// ===========================================================================
INLINE uchar EEPROM_Read_Fast(uchar address) {
    EEADR = address; RD = 1; NOP(); NOP(); return EEDAT;
}

void EEPROM_Write_Fast(uchar address, uchar data) {
    uchar gie_state = GIE;
    GIE = 0;
    EEADR = address; EEDAT = data; EEIF = 0;
    EECON1 |= 0x34; WR = 1;
    NOP(); NOP(); NOP(); NOP();
    while (WR);
    GIE = gie_state;
}

void save_paired_remote(ulong remote_id) {
    EEPROM_Write_Fast(EEPROM_PAIRED_FLAG_ADDR,   PAIRED_MAGIC);
    EEPROM_Write_Fast(EEPROM_REMOTE_ID_ADDR + 0, (uchar)(remote_id >> 16));
    EEPROM_Write_Fast(EEPROM_REMOTE_ID_ADDR + 1, (uchar)(remote_id >> 8));
    EEPROM_Write_Fast(EEPROM_REMOTE_ID_ADDR + 2, (uchar)(remote_id));
}

void load_paired_remote(void) {
    if (EEPROM_Read_Fast(EEPROM_PAIRED_FLAG_ADDR) == PAIRED_MAGIC) {
        paired_remote_id  = 0;
        paired_remote_id |= ((ulong)EEPROM_Read_Fast(EEPROM_REMOTE_ID_ADDR + 0) << 16);
        paired_remote_id |= ((ulong)EEPROM_Read_Fast(EEPROM_REMOTE_ID_ADDR + 1) << 8);
        paired_remote_id |= ((ulong)EEPROM_Read_Fast(EEPROM_REMOTE_ID_ADDR + 2));
        is_paired = 1;
    } else {
        is_paired = 0; paired_remote_id = 0;
    }
}

void unpair_remote(void) {
    EEPROM_Write_Fast(EEPROM_PAIRED_FLAG_ADDR, 0x00);
    is_paired = 0; paired_remote_id = 0;
}

// ===========================================================================
// System init
// ===========================================================================
void SYS_INITIAL(void) {
    OSCCON = SYS_OSCCON;
    OPTION = 0b00001000;
    DelayMs(40);
    INTCON = 0;
    PORTA = PORTB = PORTC = PORTD = 0;
    TRISA = TRISA_CONFIG; TRISB = TRISB_CONFIG;
    TRISC = TRISC_CONFIG; TRISD = TRISD_CONFIG;
    // Speed knob pins must be inputs regardless of TRISB_CONFIG
    SPEED1_PIN_TRIS |= (1 << SPEED1_PIN_BIT);
    SPEED2_PIN_TRIS |= (1 << SPEED2_PIN_BIT);
    SPEED3_PIN_TRIS |= (1 << SPEED3_PIN_BIT);
    BANKSEL4_7;
    WPUA = WPUB = WPUC = WPUD = 0;         // No pull-ups on any port
    WPDA = 0; WPDC = WPDD = 0;             // No pull-downs on A/C/D
    // Enable internal pull-downs on PB0, PB1, PB2 (speed knob pins).
    // Floating (disconnected) pins are now held LOW = 000 = stop state,
    // preventing spurious speed/start commands when knob is not connected.
    WPDB = (1 << SPEED1_PIN_BIT);         // PB0
    WPDC = (1 << SPEED2_PIN_BIT) | (1 << SPEED3_PIN_BIT);

    BANKSEL0_3;
}

INLINE void WDT_INITIAL(void)    { CLRWDT(); WDTCON = 0b00001111; }
INLINE void TIMER0_INITIAL(void) { OPTION = 0b00000010; TMR0 = 246; T0IF = 0; T0IE = 1; }
INLINE void PA_Level_Change_INITIAL(void) { TRISA5 = 1; PAIF = 0; IOCA5 = 1; PAIE = 1; }

// ===========================================================================
// Buzzer
// ===========================================================================
INLINE void buzzer_enable(void)  { P1OE0 |=  (1 << 7); }
INLINE void buzzer_disable(void) { P1OE0 &= ~(1 << 7); }

void start_buzzer_seq(uchar type) {
    buzzer_enable();
    buzzer_state      = type;
    buzzer_step       = 0;
    buzzer_step_start = millis_fast();
}

void update_buzzer(void) {
    uint32_t now     = millis_fast();
    uint32_t elapsed = now - buzzer_step_start;

    switch (buzzer_state) {
    case 1: // START
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_3100Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: PWM3_SetFreq_1900Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 2: PWM3_SetFreq_2400Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 3: PWM3_SetFreq_1600Hz(); if (elapsed >= 600) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 2: // STOP
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_1900Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: PWM3_SetFreq_2400Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 2: PWM3_SetFreq_1600Hz(); if (elapsed >= 400) { buzzer_step++; buzzer_step_start = now; } break;
        case 3: PWM3_SetFreq_3100Hz(); if (elapsed >= 600) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 3: // ACTION
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_3100Hz(); if (elapsed >= 200) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: PWM3_SetFreq_2400Hz(); if (elapsed >= 800) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 4: // PAIRING ENTERED
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_1600Hz(); if (elapsed >= 150) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: PWM3_SetFreq_1900Hz(); if (elapsed >= 150) { buzzer_step++; buzzer_step_start = now; } break;
        case 2: PWM3_SetFreq_2400Hz(); if (elapsed >= 150) { buzzer_step++; buzzer_step_start = now; } break;
        case 3: PWM3_SetFreq_3100Hz(); if (elapsed >= 300) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 5: // PAIRING SUCCESS
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_2400Hz(); if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: buzzer_disable();      if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 2: PWM3_SetFreq_2400Hz(); if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 3: buzzer_disable();      if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 4: PWM3_SetFreq_3100Hz(); if (elapsed >= 500) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 6: // PAIRING TIMEOUT
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_1900Hz(); if (elapsed >= 300) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: PWM3_SetFreq_1600Hz(); if (elapsed >= 600) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    case 7: // FACTORY RESET
        switch (buzzer_step) {
        case 0: PWM3_SetFreq_3100Hz(); if (elapsed >= 200) { buzzer_step++; buzzer_step_start = now; } break;
        case 1: buzzer_disable();      if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 2: PWM3_SetFreq_2400Hz(); if (elapsed >= 200) { buzzer_step++; buzzer_step_start = now; } break;
        case 3: buzzer_disable();      if (elapsed >= 100) { buzzer_step++; buzzer_step_start = now; } break;
        case 4: PWM3_SetFreq_1600Hz(); if (elapsed >= 500) { buzzer_disable(); buzzer_state = 0; }    break;
        }
        break;
    }
}

// ===========================================================================
// read_current_pin_state  (shared by both decoders)
//
// Decodes one-hot speed pins.
// Returns out_speed = 0xFF on any invalid / transitional multi-pin state.
// Callers MUST treat 0xFF as "ignore this sample".
// ===========================================================================
void read_current_pin_state(uchar *out_speed, uchar *out_running) {
    uchar s1 = READ_SPEED1();
    uchar s2 = READ_SPEED2();
    uchar s3 = READ_SPEED3();

    if      (!s1 && !s2 && !s3) { *out_speed = 0; *out_running = 0; }
    else if ( s1 && !s2 && !s3) { *out_speed = 1; *out_running = 1; }
    else if (!s1 &&  s2 && !s3) { *out_speed = 2; *out_running = 1; }
    else if (!s1 && !s2 &&  s3) { *out_speed = 3; *out_running = 1; }
    else                         { *out_speed = 0xFF; *out_running = 0xFF; }
}

// ===========================================================================
// seed_knob_shadow
//
// Called after any RF or UART command changes motor state.
// Snapshots the current physical pin reading into last_pin_* and arms
// knob_override_active.
//
// While the override is active, knob_decode_input() updates last_pin_* to
// whatever the knob is currently reading each pass (absorbing it silently),
// so the override clears only when the knob moves to a position that differs
// from what it was at the moment the next transition is detected.
// ===========================================================================
void seed_knob_shadow(void) {
    uchar s, r;
    read_current_pin_state(&s, &r);
    if (s != 0xFF) {
        last_pin_speed   = s;
        last_pin_running = r;
    }
    knob_override_active = 1;
}

// ===========================================================================
// apply_motor_command  —  THE ONLY FUNCTION THAT CALLS UART_Transmit
//
// Parameter
//   from_rf : 1 = called from rf_decode_input
//             0 = called from knob_decode_input
//
// Reads the pending intent variables (rf_* or knob_*), compares each one
// against the corresponding actual_* variable, and sends UART commands for
// only the fields that differ.  actual_* is updated after each send so
// the other source never re-transmits the same command.
//
// Processing order (fixed):
//   1. Stop / Start  — must arrive before speed so the controller sees
//                      START before any speed command.
//   2. Speed         — only while motor is running.
//   3. Relay 1       — independent of motor run state.
//   4. Relay 2       — independent of motor run state.
// ===========================================================================
void apply_motor_command(uchar from_rf) {
    uchar p_running, p_speed, p_relay1, p_relay2;

    if (from_rf) {
        if (!rf_dirty) return;
        rf_dirty  = 0;
        p_running = rf_running;
        p_speed   = rf_speed;
        p_relay1  = rf_relay1;
        p_relay2  = rf_relay2;
    } else {
        if (!knob_dirty) return;
        knob_dirty = 0;
        p_running  = knob_running;
        p_speed    = knob_speed;
        p_relay1   = knob_relay1;
        p_relay2   = knob_relay2;
    }

    // ----- 1. Stop / Start --------------------------------------------------
    if (p_running != actual_running) {
        if (!p_running) {
            // STOP motor — relays are power-gated: force both OFF on power down.
            // Set p_relay1/p_relay2 to 0 so blocks 3 and 4 below transmit
            // the relay OFF commands before the caller returns.
            start_stop_state = 0;
            UART_Transmit(1, CMD_STOP);
            actual_running = 0;
            p_relay1 = 0;
            p_relay2 = 0;
            start_buzzer_seq(2);
        } else {
            // START motor
            start_stop_state = 1;
            UART_Transmit(1, CMD_START);
            actual_running = 1;
            start_buzzer_seq(1);
        }
    }

    // ----- 2. Speed  (only while motor is running) --------------------------
    if (actual_running && (p_speed != actual_speed)) {
        uchar cmd = 0;
        switch (p_speed) {
            case 1: cmd = CMD_SPEED_1; break;
            case 2: cmd = CMD_SPEED_2; break;
            case 3: cmd = CMD_SPEED_3; break;
            default: break;
        }
        if (cmd) {
            UART_Transmit(1, cmd);
            actual_speed = p_speed;
            start_buzzer_seq(3);
        }
    }

    // ----- 3. Relay 1  (power-gated: OFF when motor stops, ON only while running) ---
    if (p_relay1 != actual_relay1) {
        if (p_relay1) { RELAY1_ON();  relay1_state = 1; UART_Transmit(1, CMD_RELAY1_ON);  }
        else          { RELAY1_OFF(); relay1_state = 0; UART_Transmit(1, CMD_RELAY1_OFF); }
        actual_relay1 = p_relay1;
        // Only play action beep for a standalone relay toggle while motor is
        // running.  If motor just stopped (actual_running now 0), the stop
        // buzzer sequence is already playing — don't overwrite it.
        if (actual_running) start_buzzer_seq(3);
    }

    // ----- 4. Relay 2  (power-gated: OFF when motor stops, ON only while running) ---
    if (p_relay2 != actual_relay2) {
        if (p_relay2) { RELAY2_ON();  relay2_state = 1; UART_Transmit(1, CMD_RELAY2_ON);  }
        else          { RELAY2_OFF(); relay2_state = 0; UART_Transmit(1, CMD_RELAY2_OFF); }
        actual_relay2 = p_relay2;
        // Same logic: only beep for standalone relay toggle, not for
        // power-off-forced relay OFF.
        if (actual_running) start_buzzer_seq(3);
    }
}

// ===========================================================================
// Pairing helpers
// ===========================================================================
void enter_pairing_mode(void) {
    pairing_state      = PAIRING_STATE_ACTIVE;
    pairing_mode_start = millis_fast();
    start_buzzer_seq(4);
}

void exit_pairing_mode(void) {
    pairing_state        = PAIRING_STATE_IDLE;
    pairing_detect_start = 0;
}

void pair_remote(ulong remote_id) {

    paired_remote_id = remote_id;
    is_paired        = 1;
    save_paired_remote(remote_id);
    start_buzzer_seq(5);

    // Reset motor and relay hardware
    RELAY1_OFF(); RELAY2_OFF();
    relay1_state     = 0;
    relay2_state     = 0;
    start_stop_state = 0;

    // Reset actual state
    actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 = 0;

    // Reset both intent sets
    rf_running  = 0; rf_speed  = 3; rf_relay1  = 0; rf_relay2  = 0; rf_dirty   = 0;
    knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirty = 0;

    // Seed knob shadow to the zero (stop) state.
    // Pull-downs ensure a disconnected knob reads 000, so this matches
    // physical reality.  Prevents a false trigger on the first knob read
    // after pairing completes.
    last_pin_speed   = 0;
    last_pin_running = 0;
    knob_override_active = 1;   // Require deliberate knob move before pins act

    exit_pairing_mode();
}

// ===========================================================================
// rf_decode_input  —  INPUT DECODER #1 (RF remote)
//
// Translates RF button codes into changes on rf_* intent variables,
// then calls apply_motor_command(1).
//
// Pre-pairing rule
// ----------------
//   While is_paired == 0, ONLY the PAIR button long-press state machine
//   runs.  Every other button is silently discarded.  This ensures the
//   device cannot be controlled before a remote has been paired.
//
// Post-pairing relay rule
// -----------------------
//   RF_BTN_RELAY1_TOGGLE and RF_BTN_RELAY2_TOGGLE are power-gated:
//   they only act when actual_running == 1 (motor is truly running).
//   Speed buttons are likewise gated on actual_running.
//   RF_BTN_START toggles off actual_running so it is always in sync
//   regardless of whether the master board issued CMD_START/CMD_STOP.
//   When the power button turns the motor OFF, both relay intents are
//   forced to 0 so apply_motor_command() sends the OFF commands.
//
// This function does NOT call UART_Transmit directly.
// ===========================================================================
void rf_decode_input(void) {
    if (!RF_ProcessReceivedMessage()) return;

    ulong    rf_code   = code;
    if (rf_code == 0)  return;

    uint32_t now       = milliseconds;
    ulong    remote_id = (rf_code >> 12) & 0xFFFFF;
    uint     button    = rf_code & 0xFFF;

    // ---- Pairing long-press detection --------------------------------------
    if (button == RF_BTN_PAIR) {
        if (pairing_state == PAIRING_STATE_IDLE) {
            pairing_state        = PAIRING_STATE_DETECTING;
            pairing_detect_start = now;
            last_rf_code         = rf_code;
            last_rf_time         = now;
            return;
        } else if (pairing_state == PAIRING_STATE_DETECTING) {
            if ((now - pairing_detect_start) >= PAIRING_LONG_PRESS_MS)
                enter_pairing_mode();
            last_rf_code = rf_code;
            last_rf_time = now;
            return;
        } else if (pairing_state == PAIRING_STATE_ACTIVE) {
            return; // PAIR button ignored once pairing mode is active
        }
    } else {
        if (pairing_state == PAIRING_STATE_DETECTING) {
            // Non-PAIR button pressed during long-press window — cancel detection.
            pairing_state        = PAIRING_STATE_IDLE;
            pairing_detect_start = 0;
            // If not yet paired: discard this button entirely.
            // The user must complete pairing before any motor command is accepted.
            if (!is_paired) return;
            // Already paired: fall through and handle the button normally.
        }
    }

    // ---- Pairing active: first valid press from the remote completes pairing
    if (pairing_state == PAIRING_STATE_ACTIVE) {
        if ((now - pairing_mode_start) > PAIRING_TIMEOUT_MS) {
            start_buzzer_seq(6);
            exit_pairing_mode();
            return;
        }
        if (button == RF_BTN_START         ||
            button == RF_BTN_RELAY1_TOGGLE ||
            button == RF_BTN_RELAY2_TOGGLE ||
            button == RF_BTN_SPEED_LOW     ||
            button == RF_BTN_SPEED_HIGH) {
            // Stamp debounce BEFORE pair_remote() so the repeated RF
            // transmissions of this same button press are blocked when
            // rf_decode_input() re-enters on the next loop pass.
            // Without this, the repeat fires as a real motor command.
            last_rf_code = rf_code;
            last_rf_time = now;
            pair_remote(remote_id);
        }
        return;
    }

    // ---- Normal operation --------------------------------------------------
    // Hard gate: no motor commands until pairing is complete.
    if (!is_paired)                    return;
    if (remote_id != paired_remote_id) return;

    // Debounce
    if (rf_code == last_rf_code && (now - last_rf_time) < RF_DEBOUNCE_MS) return;
    last_rf_code = rf_code;
    last_rf_time = now;

    // Translate button press — update rf_* intent variables only
    uchar changed = 0;

    switch (button) {

        case RF_BTN_START:
            // Power button: toggle motor run state.
            // Use actual_running as the truth source so the toggle is always
            // correct even if the master board sent CMD_START / CMD_STOP
            // directly (which updates actual_running but not rf_running).
            // Powering OFF also forces both relays off — they are power-gated.
            rf_running = !actual_running;
            if (!rf_running) {
                rf_relay1 = 0;
                rf_relay2 = 0;
            }
            changed = 1;
            break;

        case RF_BTN_SPEED_LOW:
            // Decrease speed — only while motor is actually running
            if (actual_running && rf_speed > 1) {
                rf_speed--;
                changed = 1;
            }
            break;

        case RF_BTN_SPEED_HIGH:
            // Increase speed — only while motor is actually running
            if (actual_running && rf_speed < 3) {
                rf_speed++;
                changed = 1;
            }
            break;

        case RF_BTN_RELAY1_TOGGLE:
            // Relay 1 toggle — only while motor is actually running
            if (actual_running) {
                rf_relay1 = !rf_relay1;
                changed   = 1;
            }
            break;

        case RF_BTN_RELAY2_TOGGLE:
            // Relay 2 toggle — only while motor is actually running
            if (actual_running) {
                rf_relay2 = !rf_relay2;
                changed   = 1;
            }
            break;

        default:
            return;
    }

    if (!changed) return;

    rf_dirty = 1;

    // Arm knob override — knob stays quiet until user physically moves it
    seed_knob_shadow();

    apply_motor_command(1);     // 1 = called from RF path
}

// ===========================================================================
// knob_decode_input  —  INPUT DECODER #2 (physical speed knob)
//
// Hardware context
// ----------------
//   PB0/PB1/PB2 have internal pull-downs enabled (set in SYS_INITIAL).
//   A disconnected or unpowered knob therefore reads 000 = stop state,
//   which is the safe zero state.  No false speed or start commands are
//   generated while the knob is absent.
//
// Edge-only model
// ---------------
//   The function compares the current pin reading to last_pin_speed /
//   last_pin_running.  It returns immediately if nothing has changed.
//   Only a genuine transition — e.g. 000->010 or 001->000 — triggers
//   an intent update and a call to apply_motor_command().
//
// Other rules
// -----------
//   - Respects knob_override_active: stays silent until the knob physically
//     moves away from the position recorded when the override was armed.
//   - Does NOT modify relay intent; relays are RF/UART-only.
//     actual_relay* is carried forward so apply_motor_command() never
//     generates a relay UART command from a knob event.
//   - Does NOT call UART_Transmit directly.
// ===========================================================================
void knob_decode_input(void) {
    uchar pin_speed, pin_running;

    read_current_pin_state(&pin_speed, &pin_running);

    // Discard transitional / invalid one-hot states.
    // With pull-downs, this is rare, but handle it defensively.
    if (pin_speed == 0xFF) return;

    // ---- Edge detection: ignore if nothing has changed --------------------
    // This is the primary guard.  The loop runs continuously; without this
    // check every pass would re-fire even when the knob is sitting still.
    if (pin_speed   == last_pin_speed &&
        pin_running == last_pin_running) {
        return;     // No transition — nothing to do
    }

    // ---- Override active: swallow the transition silently ------------------
    // RF or UART commanded a state change.  The knob may not have moved at
    // all — the "change" we detected above could be the result of the shadow
    // being seeded to the physical pin position when the override was armed.
    // We only clear the override and act once the knob moves to a NEW
    // position, i.e. the current reading differs from the seeded shadow.
    if (knob_override_active) {
        // Update the shadow to the current position so the override stays
        // armed for this reading.  The next genuine movement will differ.
        last_pin_speed   = pin_speed;
        last_pin_running = pin_running;
        return;
    }

    // ---- Genuine knob transition — commit and act -------------------------
    last_pin_speed   = pin_speed;
    last_pin_running = pin_running;

    // Translate pin state to knob intent.
    // On stop (000): relays are power-gated — force both OFF.
    // On run: carry actual relay state so the knob never independently
    //         changes relay state (relays are RF-controlled while running).
    if (!pin_running) {
        knob_running = 0;               // 000 = stop state
        knob_relay1  = 0;               // power-off forces relays OFF
        knob_relay2  = 0;
    } else {
        knob_running = 1;
        knob_speed   = pin_speed;       // 1 / 2 / 3
        knob_relay1  = actual_relay1;   // knob does not control relays
        knob_relay2  = actual_relay2;
    }

    knob_dirty = 1;

    apply_motor_command(0);     // 0 = called from knob path
}

// ===========================================================================
// process_uart_rx  —  commands pushed DOWN from the master board
//
// These arrive pre-resolved.  Each command is applied directly to the
// hardware and actual_* variables, then both rf_* and knob_* intent sets
// are synchronised so neither local source fights back immediately.
// ===========================================================================
void process_uart_rx(void) {
    if (!uart1_data_ready) return;

    uchar cmd        = uart1_last_byte;
    uart1_data_ready = 0;

    switch (cmd) {

        case CMD_RELAY1_ON:
            RELAY1_ON(); relay1_state = 1;
            actual_relay1 = 1;
            rf_relay1     = 1;
            knob_relay1   = 1;
            start_buzzer_seq(3);
            break;

        case CMD_RELAY1_OFF:
            RELAY1_OFF(); relay1_state = 0;
            actual_relay1 = 0;
            rf_relay1     = 0;
            knob_relay1   = 0;
            start_buzzer_seq(3);
            break;

        case CMD_RELAY2_ON:
            RELAY2_ON(); relay2_state = 1;
            actual_relay2 = 1;
            rf_relay2     = 1;
            knob_relay2   = 1;
            start_buzzer_seq(3);
            break;

        case CMD_RELAY2_OFF:
            RELAY2_OFF(); relay2_state = 0;
            actual_relay2 = 0;
            rf_relay2     = 0;
            knob_relay2   = 0;
            start_buzzer_seq(3);
            break;

        case CMD_STOP:
            // Stop motor and force both relays OFF — relays are power-gated.
            RELAY1_OFF(); RELAY2_OFF();
            relay1_state     = 0;
            relay2_state     = 0;
            actual_relay1    = 0; actual_relay2    = 0;
            rf_relay1        = 0; rf_relay2        = 0;
            knob_relay1      = 0; knob_relay2      = 0;
            start_stop_state = 0;
            actual_running   = 0;
            rf_running       = 0;
            knob_running     = 0;
            rf_dirty         = 0;
            knob_dirty       = 0;
            seed_knob_shadow();
            start_buzzer_seq(2);
            break;

        case CMD_START:
            start_stop_state = 1;
            actual_running   = 1;
            rf_running       = 1;
            knob_running     = 1;
            rf_dirty         = 0;
            knob_dirty       = 0;
            seed_knob_shadow();
            start_buzzer_seq(1);
            break;

        default:
            break;
    }
}

// ===========================================================================
// check_factory_reset
//
// Holding any RF button during the first FACTORY_RESET_MS ms after boot
// triggers a full factory reset (unpair + all state cleared).
// GIE is disabled around every RF read to prevent ISR races.
// ===========================================================================
void check_factory_reset(void) {
    if (!factory_reset_check) return;

    uint32_t now = millis_fast();
    if (now < 500) return;              // Let system stabilise first

    if (now > FACTORY_RESET_MS) {
        factory_reset_check = 0;
        return;
    }

    GIE = 0;
    uchar got_msg = (msg_complete && RF_ProcessReceivedMessage() && (code != 0));
    ulong rf_code = got_msg ? code : 0;
    GIE = 1;

    if (!got_msg) return;

    // Consume this RF message — prevent rf_decode_input() from re-processing it
    factory_reset_check = 0;

    uint32_t hold_start = millis_fast();
    while ((millis_fast() - hold_start) < FACTORY_RESET_MS) {
        CLRWDT();
        GIE = 0;
        uchar still_held = (msg_complete && RF_ProcessReceivedMessage() && (code == rf_code));
        GIE = 1;
        if (!still_held) return;    // Released early — not a factory reset
    }

    // Full hold confirmed — perform factory reset
    unpair_remote();

    // Reset all actual state
    actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 = 0;

    // Reset both intent sets
    rf_running  = 0; rf_speed  = 3; rf_relay1  = 0; rf_relay2  = 0; rf_dirty   = 0;
    knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirty = 0;

    // Reset hardware mirrors
    relay1_state = 0; relay2_state = 0; start_stop_state = 0;

    last_pin_speed       = 0;
    last_pin_running     = 0;
    knob_override_active = 1;

    start_buzzer_seq(7);

    uchar i;
    for (i = 0; i < 5; i++) {
        RELAY1_ON();  DelayMs(100);
        RELAY1_OFF();
        RELAY2_ON();  DelayMs(100);
        RELAY2_OFF();
    }
}

// ===========================================================================
// Interrupt Service Routine
// ===========================================================================
void interrupt ISR(void) {
    // Timer0 — millisecond tick
    if (T0IF && T0IE) {
        TMR0 = 246; T0IF = 0;
        timer_count++;
        if (++tick_count >= 100) { milliseconds++; tick_count = 0; }
    }

    // UART1 RX — commands from master board
    if (UR1RXNEIE && UR1RXNEF) {
        uart1_last_byte                   = UR1DATL;
        uart1_rx_buffer[uart1_rx_index++] = uart1_last_byte;
        if (uart1_rx_index >= UART_BUFFER_SIZE) uart1_rx_index = 0;
        uart1_data_ready = 1;
    }

    // RF pin-change (PA5)
    if (PAIF && PAIE) {
        RF_ISR_Handler();
    }
}

// ===========================================================================
// Main
// ===========================================================================
void main(void) {
    SYS_INITIAL();
    TIMER0_INITIAL();
    WDT_INITIAL();
    PWM3_BuzzerMode_Init();
    PA_Level_Change_INITIAL();
    RF_Init();
    UART_Init(UART1);

    RELAY1_PIN_OUTPUT();
    RELAY2_PIN_OUTPUT();
    BUZZER_PIN_OUTPUT();

    load_paired_remote();

    // Clear volatile state
    milliseconds         = 0; tick_count       = 0;
    uart1_rx_index       = 0; uart1_data_ready = 0; uart1_last_byte = 0;
    last_rf_code         = 0; last_rf_time     = 0;
    relay1_state         = 0; relay2_state     = 0; start_stop_state = 0;
    pairing_state        = PAIRING_STATE_IDLE;
    pairing_detect_start = 0;
    power_on_time        = 0;

    // Initialise actual state
    actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 = 0;

    // Initialise both intent sets to match actual state
    rf_running  = 0; rf_speed  = 3; rf_relay1  = 0; rf_relay2  = 0; rf_dirty   = 0;
    knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirty = 0;

    // With internal pull-downs on PB0/PB1/PB2, a disconnected knob always
    // reads 000 (stop state).  Seed the shadow to that zero state.
    // When the knob is physically connected and moved, the transition away
    // from 000 will be detected as the first genuine edge.
    last_pin_speed   = 0;
    last_pin_running = 0;
    // Override active at boot: a deliberate knob rotation is required before
    // the knob can start or change the motor speed.
    knob_override_active = 1;

    PEIE = 1;
    GIE  = 1;

    RELAY1_OFF();
    RELAY2_OFF();

    if (is_paired) {
        start_buzzer_seq(3); // Short beep — paired and ready
    } else {
        start_buzzer_seq(6); // Descending tone — awaiting pairing
    }

    // =========================================================================
    // Main loop
    //
    // Pass order each iteration:
    //   1. check_factory_reset — exclusive RF owner during the boot window
    //   2. knob_decode_input   — physical knob -> knob_* intent -> apply
    //   3. rf_decode_input     — RF remote     -> rf_*   intent -> apply
    //   4. process_uart_rx     — master board push commands
    //   5. update_buzzer       — non-blocking buzzer state machine
    // =========================================================================
    while (1) {
        CLRWDT();

        check_factory_reset();  // Must run before rf_decode_input during boot window

        knob_decode_input();    // Physical knob decoder

        if (msg_complete) {     // RF remote decoder
            GIE = 0;
            rf_decode_input();
            GIE = 1;
        }

        process_uart_rx();      // Master board command handler

        update_buzzer();        // Non-blocking buzzer sequencer
    }
}