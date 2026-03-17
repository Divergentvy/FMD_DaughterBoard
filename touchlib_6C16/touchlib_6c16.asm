//Deviec:FT62FCCX
//-----------------------Variable---------------------------------
		_milliseconds		EQU		20H
		_tick_count		EQU		4BH
		_uart1_rx_buffer		EQU		A0H
		_uart1_rx_index		EQU		7DH
		_uart1_data_ready		EQU		4AH
		_uart1_last_byte		EQU		49H
		_actual_running		EQU		48H
		_actual_speed		EQU		6EH
		_actual_relay1		EQU		47H
		_actual_relay2		EQU		46H
		_rf_running		EQU		45H
		_rf_speed		EQU		6DH
		_rf_relay1		EQU		44H
		_rf_relay2		EQU		43H
		_rf_dirty		EQU		42H
		_knob_running		EQU		41H
		_knob_speed		EQU		6CH
		_knob_relay1		EQU		40H
		_knob_relay2		EQU		3FH
		_knob_dirty		EQU		3EH
		_last_rf_code		EQU		C3H
		_last_rf_time		EQU		BFH
		_pairing_state		EQU		3DH
		_pairing_detect_start		EQU		BBH
		_pairing_mode_start		EQU		B7H
		_paired_remote_id		EQU		B3H
		_is_paired		EQU		3CH
		_factory_reset_check		EQU		6BH
		_buzzer_state		EQU		3BH
		_buzzer_step		EQU		3AH
		_buzzer_step_start		EQU		AFH
		_last_pin_speed		EQU		39H
		_last_pin_running		EQU		38H
		_knob_override_active		EQU		37H
		_temp		EQU		70H
		_RF_Flag		EQU		34H
		_code		EQU		24H
		_pulse_width		EQU		7AH
		_start_time		EQU		2CH
		_rf_bit_count		EQU		7CH
		_rf_byte_count		EQU		33H
		_rf_byte		EQU		32H
		_rf_message		EQU		AAH
		_started		EQU		31H
		_gap_time		EQU		2AH
		_bit_time1		EQU		78H
		_bit_time2		EQU		28H
		_invert_flag		EQU		30H
		_msg_complete		EQU		4CH
		_timer_count		EQU		2EH
		_uiRX_t		EQU		36H
		_data		EQU		35H
//		update_buzzer@elapsed		EQU		55H
//		update_buzzer@now		EQU		51H
//		PWM3_BuzzerMode_SetFreq@pr2		EQU		4DH
//		rf_decode_input@now		EQU		67H
//		rf_decode_input@rf_code		EQU		63H
//		rf_decode_input@remote_id		EQU		5CH
//		rf_decode_input@button		EQU		61H
//		rf_decode_input@changed		EQU		60H
//		pair_remote@remote_id		EQU		54H
//		save_paired_remote@remote_id		EQU		50H
//		process_uart_rx@cmd		EQU		55H
//		seed_knob_shadow@s		EQU		54H
//		seed_knob_shadow@r		EQU		53H
//		EEPROM_Read_Fast@address		EQU		4DH
//		EEPROM_Read_Fast@address		EQU		4DH
//		EEPROM_Read_Fast@address		EQU		4DH
//		knob_decode_input@pin_speed		EQU		59H
//		knob_decode_input@pin_running		EQU		58H
//		read_current_pin_state@out_speed		EQU		52H
//		read_current_pin_state@s3		EQU		51H
//		read_current_pin_state@s2		EQU		50H
//		read_current_pin_state@s1		EQU		4FH
//		read_current_pin_state@out_speed		EQU		52H
//		read_current_pin_state@out_running		EQU		4DH
//		read_current_pin_state@out_speed		EQU		52H
//		apply_motor_command@from_rf		EQU		52H
//		apply_motor_command@cmd		EQU		54H
//		apply_motor_command@p_relay2		EQU		57H
//		apply_motor_command@p_relay1		EQU		56H
//		apply_motor_command@p_speed		EQU		55H
//		apply_motor_command@p_running		EQU		53H
//		apply_motor_command@from_rf		EQU		52H
//		apply_motor_command@from_rf		EQU		52H
//		UART_Transmit@uart		EQU		4EH
//		UART_Transmit@uart		EQU		4EH
//		UART_Transmit@data		EQU		4DH
//		UART_Transmit@uart		EQU		4EH
//		check_factory_reset@still_held		EQU		62H
//		check_factory_reset@now		EQU		65H
//		check_factory_reset@rf_code		EQU		5EH
//		check_factory_reset@hold_start		EQU		5AH
//		check_factory_reset@i		EQU		6AH
//		check_factory_reset@got_msg		EQU		69H
//		EEPROM_Write_Fast@address		EQU		4EH
//		EEPROM_Write_Fast@gie_state		EQU		4FH
//		EEPROM_Write_Fast@address		EQU		4EH
//		EEPROM_Write_Fast@data		EQU		4DH
//		EEPROM_Write_Fast@address		EQU		4EH
//		start_buzzer_seq@type		EQU		51H
//		start_buzzer_seq@type		EQU		51H
//		start_buzzer_seq@type		EQU		51H
//		RF_ProcessReceivedMessage@i		EQU		55H
//		UART_Init@uart		EQU		4DH
//		UART_Init@uart		EQU		4DH
//		UART_Init@uart		EQU		4DH
//		DelayMs@time		EQU		4FH
//		DelayMs@j		EQU		51H
//		DelayMs@i		EQU		50H
//		DelayMs@time		EQU		4FH
//		DelayMs@time		EQU		4FH
//		DelayUs@time		EQU		4DH
//		RF_ClearMessageBuffer@i		EQU		4DH
//		RF_ISR_Handler@dummy		EQU		74H
//		i1RF_ClearMessageBuffer@i		EQU		71H
//-----------------------Variable END---------------------------------


		//;main.C: 246: EEADR = address; RD = 1; __nop(); __nop(); return EEDAT;
		BCR 	PCLATH,5 		//0000 	128A
		BCR 	PCLATH,4 		//0001 	120A
		BCR 	PCLATH,3 		//0002 	118A
		LJUMP 	0FH 			//0003 	380F
		STR 	7EH 			//0004 	01FE
		SWAPR 	STATUS,0 		//0005 	0703
		STR 	75H 			//0006 	01F5
		LDR 	FSR,0 			//0007 	0804
		STR 	76H 			//0008 	01F6
		LDR 	PCLATH,0 		//0009 	080A
		STR 	77H 			//000A 	01F7
		BCR 	PCLATH,5 		//000B 	128A
		BCR 	PCLATH,4 		//000C 	120A
		BCR 	PCLATH,3 		//000D 	118A
		LJUMP 	35H 			//000E 	3835
		BCR 	PCLATH,5 		//000F 	128A
		BCR 	PCLATH,4 		//0010 	120A
		BCR 	PCLATH,3 		//0011 	118A
		LJUMP 	7DDH 			//0012 	3FDD
		ORG		0017H
		CLRWDT	 			//0017 	0001
		CLRR 	INDF 			//0018 	0100
		INCR	FSR,1 			//0019 	0984
		XORWR 	FSR,0 			//001A 	0404
		BTSC 	STATUS,2 		//001B 	1503
		RETW 	0H 			//001C 	2100
		XORWR 	FSR,0 			//001D 	0404
		LJUMP 	18H 			//001E 	3818

		//;rf.c: 50: RF_ClearMessageBuffer();
		LCALL 	28H 			//001F 	3028

		//;rf.c: 51: msg_complete = 0;
		CLRR 	4CH 			//0020 	014C

		//;rf.c: 52: started = 0;
		CLRR 	31H 			//0021 	0131

		//;rf.c: 56: rf_code_processed = 0;
		CLRR 	24H 			//0022 	0124
		CLRR 	25H 			//0023 	0125
		CLRR 	26H 			//0024 	0126
		CLRR 	27H 			//0025 	0127

		//;rf.c: 57: RF_Flag = 0;
		CLRR 	34H 			//0026 	0134
		RET		 					//0027 	0004

		//;rf.c: 64: unsigned char i;
		//;rf.c: 65: for (i = 0; i < 5; i++) {
		BCR 	STATUS,5 		//0028 	1283
		CLRR 	4DH 			//0029 	014D

		//;rf.c: 66: rf_message[i] = 0;
		LDR 	4DH,0 			//002A 	084D
		ADDWI 	AAH 			//002B 	27AA
		STR 	FSR 			//002C 	0184
		BCR 	STATUS,7 		//002D 	1383
		LDWI 	5H 			//002E 	2A05
		CLRR 	INDF 			//002F 	0100
		INCR	4DH,1 			//0030 	09CD
		SUBWR 	4DH,0 			//0031 	0C4D
		BTSS 	STATUS,0 		//0032 	1C03
		LJUMP 	2AH 			//0033 	382A

		//;rf.c: 67: }
		//;rf.c: 68: rf_bit_count = 8;
		//;rf.c: 69: rf_byte_count = 0;
		//;rf.c: 70: bit_time1 = 0;
		//;rf.c: 71: bit_time2 = 0;
		//;rf.c: 72: invert_flag = 0;
		LJUMP 	125H 			//0034 	3925

		//;main.C: 965: if (T0IF && T0IE) {
		BTSC 	INTCON,2 		//0035 	150B
		BTSS 	INTCON,5 		//0036 	1E8B
		LJUMP 	4DH 			//0037 	384D

		//;main.C: 966: TMR0 = 246; T0IF = 0;
		LDWI 	F6H 			//0038 	2AF6
		BCR 	STATUS,5 		//0039 	1283
		BCR 	STATUS,6 		//003A 	1303
		STR 	1H 			//003B 	0181
		BCR 	INTCON,2 		//003C 	110B

		//;main.C: 967: timer_count++;
		INCR	2EH,1 			//003D 	09AE
		BTSC 	STATUS,2 		//003E 	1503
		INCR	2FH,1 			//003F 	09AF

		//;main.C: 968: if (++tick_count >= 100) { milliseconds++; tick_count = 0; }
		LDWI 	64H 			//0040 	2A64
		INCR	4BH,1 			//0041 	09CB
		SUBWR 	4BH,0 			//0042 	0C4B
		BTSS 	STATUS,0 		//0043 	1C03
		LJUMP 	4DH 			//0044 	384D
		INCR	20H,1 			//0045 	09A0
		BTSC 	STATUS,2 		//0046 	1503
		INCR	21H,1 			//0047 	09A1
		BTSC 	STATUS,2 		//0048 	1503
		INCR	22H,1 			//0049 	09A2
		BTSC 	STATUS,2 		//004A 	1503
		INCR	23H,1 			//004B 	09A3
		CLRR 	4BH 			//004C 	014B

		//;main.C: 969: }
		//;main.C: 972: if (UR1RXNEIE && UR1RXNEF) {
		BSR 	STATUS,5 		//004D 	1A83
		BCR 	STATUS,6 		//004E 	1303
		BTSC 	13H,1 			//004F 	1493
		BTSS 	15H,1 			//0050 	1C95
		LJUMP 	62H 			//0051 	3862

		//;main.C: 973: uart1_last_byte = UR1DATL;
		LDR 	10H,0 			//0052 	0810
		BCR 	STATUS,5 		//0053 	1283
		STR 	49H 			//0054 	01C9

		//;main.C: 974: uart1_rx_buffer[uart1_rx_index++] = uart1_last_byte;
		LDR 	7DH,0 			//0055 	087D
		ADDWI 	A0H 			//0056 	27A0
		STR 	FSR 			//0057 	0184
		LDR 	49H,0 			//0058 	0849
		BCR 	STATUS,7 		//0059 	1383
		STR 	INDF 			//005A 	0180
		INCR	7DH,1 			//005B 	09FD

		//;main.C: 975: if (uart1_rx_index >= 10) uart1_rx_index = 0;
		LDWI 	AH 			//005C 	2A0A
		SUBWR 	7DH,0 			//005D 	0C7D
		BTSC 	STATUS,0 		//005E 	1403
		CLRR 	7DH 			//005F 	017D

		//;main.C: 976: uart1_data_ready = 1;
		LDWI 	1H 			//0060 	2A01
		STR 	4AH 			//0061 	01CA

		//;main.C: 977: }
		//;main.C: 980: if (PAIF && PAIE) {
		BTSC 	INTCON,0 		//0062 	140B
		BTSS 	INTCON,3 		//0063 	1D8B
		LJUMP 	66H 			//0064 	3866

		//;main.C: 981: RF_ISR_Handler();
		LCALL 	6FH 			//0065 	306F
		LDR 	77H,0 			//0066 	0877
		STR 	PCLATH 			//0067 	018A
		LDR 	76H,0 			//0068 	0876
		STR 	FSR 			//0069 	0184
		SWAPR 	75H,0 			//006A 	0775
		STR 	STATUS 			//006B 	0183
		SWAPR 	7EH,1 			//006C 	07FE
		SWAPR 	7EH,0 			//006D 	077E
		RETI		 			//006E 	0009

		//;rf.c: 108: volatile unsigned char dummy = PORTA;
		BCR 	STATUS,5 		//006F 	1283
		LDR 	5H,0 			//0070 	0805
		STR 	74H 			//0071 	01F4

		//;rf.c: 109: PAIF = 0;
		BCR 	INTCON,0 		//0072 	100B

		//;rf.c: 112: if (!(PA5)) {
		BTSC 	5H,5 			//0073 	1685
		LJUMP 	7AH 			//0074 	387A

		//;rf.c: 113: start_time = timer_count;
		LDR 	2FH,0 			//0075 	082F
		STR 	2DH 			//0076 	01AD
		LDR 	2EH,0 			//0077 	082E
		STR 	2CH 			//0078 	01AC

		//;rf.c: 114: }
		RET		 					//0079 	0004

		//;rf.c: 116: else {
		//;rf.c: 117: if (start_time != 0) {
		LDR 	2CH,0 			//007A 	082C
		IORWR 	2DH,0 			//007B 	032D
		BTSC 	STATUS,2 		//007C 	1503
		RET		 					//007D 	0004

		//;rf.c: 118: pulse_width = timer_count - start_time;
		LDR 	2FH,0 			//007E 	082F
		STR 	7BH 			//007F 	01FB
		LDR 	2EH,0 			//0080 	082E
		STR 	7AH 			//0081 	01FA
		LDR 	2CH,0 			//0082 	082C
		SUBWR 	7AH,1 			//0083 	0CFA
		LDR 	2DH,0 			//0084 	082D
		BTSS 	STATUS,0 		//0085 	1C03
		DECR 	7BH,1 			//0086 	0DFB
		SUBWR 	7BH,1 			//0087 	0CFB

		//;rf.c: 119: start_time = 0;
		CLRR 	2CH 			//0088 	012C
		CLRR 	2DH 			//0089 	012D

		//;rf.c: 122: if (pulse_width < 1600) {
		LDWI 	6H 			//008A 	2A06
		SUBWR 	7BH,0 			//008B 	0C7B
		LDWI 	40H 			//008C 	2A40
		BTSC 	STATUS,2 		//008D 	1503
		SUBWR 	7AH,0 			//008E 	0C7A
		BTSC 	STATUS,0 		//008F 	1403
		LJUMP 	E2H 			//0090 	38E2

		//;rf.c: 125: if (started) {
		LDR 	31H,0 			//0091 	0831
		BTSC 	STATUS,2 		//0092 	1503
		LJUMP 	10AH 			//0093 	390A

		//;rf.c: 128: if ((pulse_width > 10) && (pulse_width < 150)) {
		LDWI 	0H 			//0094 	2A00
		SUBWR 	7BH,0 			//0095 	0C7B
		LDWI 	BH 			//0096 	2A0B
		BTSC 	STATUS,2 		//0097 	1503
		SUBWR 	7AH,0 			//0098 	0C7A
		BTSS 	STATUS,0 		//0099 	1C03
		LJUMP 	100H 			//009A 	3900
		LDWI 	0H 			//009B 	2A00
		SUBWR 	7BH,0 			//009C 	0C7B
		LDWI 	96H 			//009D 	2A96
		BTSC 	STATUS,2 		//009E 	1503
		SUBWR 	7AH,0 			//009F 	0C7A
		BTSC 	STATUS,0 		//00A0 	1403
		LJUMP 	100H 			//00A1 	3900

		//;rf.c: 131: if (bit_time1 == 0) {
		LDR 	78H,0 			//00A2 	0878
		IORWR 	79H,0 			//00A3 	0379
		BTSS 	STATUS,2 		//00A4 	1D03
		LJUMP 	AAH 			//00A5 	38AA

		//;rf.c: 132: bit_time1 = pulse_width;
		LDR 	7BH,0 			//00A6 	087B
		STR 	79H 			//00A7 	01F9
		LDR 	7AH,0 			//00A8 	087A
		STR 	78H 			//00A9 	01F8

		//;rf.c: 133: }
		//;rf.c: 136: if ((pulse_width > (bit_time1 - 20)) &&
		//;rf.c: 137: (pulse_width < (bit_time1 + 20))) {
		LDR 	78H,0 			//00AA 	0878
		ADDWI 	ECH 			//00AB 	27EC
		STR 	72H 			//00AC 	01F2
		LDR 	79H,0 			//00AD 	0879
		BTSC 	STATUS,0 		//00AE 	1403
		ADDWI 	1H 			//00AF 	2701
		ADDWI 	FFH 			//00B0 	27FF
		STR 	73H 			//00B1 	01F3
		LDR 	7BH,0 			//00B2 	087B
		SUBWR 	73H,0 			//00B3 	0C73
		BTSS 	STATUS,2 		//00B4 	1D03
		LJUMP 	B8H 			//00B5 	38B8
		LDR 	7AH,0 			//00B6 	087A
		SUBWR 	72H,0 			//00B7 	0C72
		BTSC 	STATUS,0 		//00B8 	1403
		LJUMP 	E4H 			//00B9 	38E4
		LDR 	78H,0 			//00BA 	0878
		ADDWI 	14H 			//00BB 	2714
		STR 	72H 			//00BC 	01F2
		LDR 	79H,0 			//00BD 	0879
		BTSC 	STATUS,0 		//00BE 	1403
		ADDWI 	1H 			//00BF 	2701
		STR 	73H 			//00C0 	01F3
		SUBWR 	7BH,0 			//00C1 	0C7B
		BTSS 	STATUS,2 		//00C2 	1D03
		LJUMP 	C6H 			//00C3 	38C6
		LDR 	72H,0 			//00C4 	0872
		SUBWR 	7AH,0 			//00C5 	0C7A
		BTSC 	STATUS,0 		//00C6 	1403
		LJUMP 	E4H 			//00C7 	38E4

		//;rf.c: 139: rf_bit_count--;
		DECR 	7CH,1 			//00C8 	0DFC

		//;rf.c: 140: rf_message[rf_byte_count] |= (1 << rf_bit_count);
		LDR 	33H,0 			//00C9 	0833
		ADDWI 	AAH 			//00CA 	27AA
		STR 	FSR 			//00CB 	0184
		LDWI 	1H 			//00CC 	2A01
		STR 	72H 			//00CD 	01F2
		INCR	7CH,0 			//00CE 	097C
		LJUMP 	D2H 			//00CF 	38D2
		BCR 	STATUS,0 		//00D0 	1003
		RLR 	72H,1 			//00D1 	05F2
		ADDWI 	FFH 			//00D2 	27FF
		BTSS 	STATUS,2 		//00D3 	1D03
		LJUMP 	D0H 			//00D4 	38D0
		LDR 	72H,0 			//00D5 	0872
		BCR 	STATUS,7 		//00D6 	1383
		IORWR 	INDF,1 		//00D7 	0380

		//;rf.c: 143: if (rf_bit_count == 0) {
		LDR 	7CH,0 			//00D8 	087C
		BTSS 	STATUS,2 		//00D9 	1D03
		RET		 					//00DA 	0004

		//;rf.c: 144: rf_byte_count++;
		INCR	33H,1 			//00DB 	09B3

		//;rf.c: 145: rf_bit_count = 8;
		LDWI 	8H 			//00DC 	2A08
		STR 	7CH 			//00DD 	01FC

		//;rf.c: 146: if (rf_byte_count >= 5) {
		LDWI 	5H 			//00DE 	2A05
		SUBWR 	33H,0 			//00DF 	0C33
		BTSS 	STATUS,0 		//00E0 	1C03
		RET		 					//00E1 	0004

		//;rf.c: 147: started = 0;
		CLRR 	31H 			//00E2 	0131
		RET		 					//00E3 	0004

		//;rf.c: 152: else {
		//;rf.c: 153: rf_bit_count--;
		DECRSZ 	7CH,1 		//00E4 	0EFC

		//;rf.c: 156: if (rf_bit_count == 0) {
		LJUMP 	EDH 			//00E5 	38ED

		//;rf.c: 157: rf_byte_count++;
		INCR	33H,1 			//00E6 	09B3

		//;rf.c: 158: rf_bit_count = 8;
		LDWI 	8H 			//00E7 	2A08
		STR 	7CH 			//00E8 	01FC

		//;rf.c: 159: if (rf_byte_count >= 5) {
		LDWI 	5H 			//00E9 	2A05
		SUBWR 	33H,0 			//00EA 	0C33
		BTSC 	STATUS,0 		//00EB 	1403

		//;rf.c: 160: started = 0;
		CLRR 	31H 			//00EC 	0131

		//;rf.c: 161: }
		//;rf.c: 162: }
		//;rf.c: 165: if (bit_time2 == 0) {
		LDR 	28H,0 			//00ED 	0828
		IORWR 	29H,0 			//00EE 	0329
		BTSS 	STATUS,2 		//00EF 	1D03
		RET		 					//00F0 	0004

		//;rf.c: 166: bit_time2 = pulse_width;
		LDR 	7BH,0 			//00F1 	087B
		STR 	29H 			//00F2 	01A9
		LDR 	7AH,0 			//00F3 	087A
		STR 	28H 			//00F4 	01A8

		//;rf.c: 167: if (bit_time1 > bit_time2) {
		LDR 	79H,0 			//00F5 	0879
		SUBWR 	29H,0 			//00F6 	0C29
		BTSS 	STATUS,2 		//00F7 	1D03
		LJUMP 	FBH 			//00F8 	38FB
		LDR 	78H,0 			//00F9 	0878
		SUBWR 	28H,0 			//00FA 	0C28
		BTSC 	STATUS,0 		//00FB 	1403
		RET		 					//00FC 	0004

		//;rf.c: 168: invert_flag = 1;
		LDWI 	1H 			//00FD 	2A01
		STR 	30H 			//00FE 	01B0
		RET		 					//00FF 	0004

		//;rf.c: 174: else {
		//;rf.c: 175: if (pulse_width > 300) {
		LDWI 	1H 			//0100 	2A01
		SUBWR 	7BH,0 			//0101 	0C7B
		LDWI 	2DH 			//0102 	2A2D
		BTSC 	STATUS,2 		//0103 	1503
		SUBWR 	7AH,0 			//0104 	0C7A
		BTSS 	STATUS,0 		//0105 	1C03
		LJUMP 	E2H 			//0106 	38E2

		//;rf.c: 176: msg_complete = 1;
		LDWI 	1H 			//0107 	2A01
		STR 	4CH 			//0108 	01CC
		LJUMP 	E2H 			//0109 	38E2

		//;rf.c: 179: }
		//;rf.c: 180: }
		//;rf.c: 182: else if (pulse_width > 300) {
		LDWI 	1H 			//010A 	2A01
		SUBWR 	7BH,0 			//010B 	0C7B
		LDWI 	2DH 			//010C 	2A2D
		BTSC 	STATUS,2 		//010D 	1503
		SUBWR 	7AH,0 			//010E 	0C7A
		BTSS 	STATUS,0 		//010F 	1C03
		RET		 					//0110 	0004

		//;rf.c: 183: started = 1;
		LDWI 	1H 			//0111 	2A01
		STR 	31H 			//0112 	01B1

		//;rf.c: 184: RF_ClearMessageBuffer();
		LCALL 	119H 			//0113 	3119

		//;rf.c: 185: gap_time = pulse_width;
		LDR 	7BH,0 			//0114 	087B
		STR 	2BH 			//0115 	01AB
		LDR 	7AH,0 			//0116 	087A
		STR 	2AH 			//0117 	01AA
		RET		 					//0118 	0004

		//;rf.c: 64: unsigned char i;
		//;rf.c: 65: for (i = 0; i < 5; i++) {
		CLRR 	71H 			//0119 	0171

		//;rf.c: 66: rf_message[i] = 0;
		LDR 	71H,0 			//011A 	0871
		ADDWI 	AAH 			//011B 	27AA
		STR 	FSR 			//011C 	0184
		BCR 	STATUS,7 		//011D 	1383
		LDWI 	5H 			//011E 	2A05
		CLRR 	INDF 			//011F 	0100
		INCR	71H,1 			//0120 	09F1
		SUBWR 	71H,0 			//0121 	0C71
		BTSS 	STATUS,0 		//0122 	1C03
		LJUMP 	11AH 			//0123 	391A

		//;rf.c: 67: }
		//;rf.c: 68: rf_bit_count = 8;
		//;rf.c: 69: rf_byte_count = 0;
		//;rf.c: 70: bit_time1 = 0;
		//;rf.c: 71: bit_time2 = 0;
		//;rf.c: 72: invert_flag = 0;
		LJUMP 	125H 			//0124 	3925
		LDWI 	8H 			//0125 	2A08
		STR 	7CH 			//0126 	01FC
		CLRR 	33H 			//0127 	0133
		CLRR 	78H 			//0128 	0178
		CLRR 	79H 			//0129 	0179
		CLRR 	28H 			//012A 	0128
		CLRR 	29H 			//012B 	0129
		CLRR 	30H 			//012C 	0130
		RET		 					//012D 	0004

		//;main.C: 287: OSCCON = 0B01110001;
		LDWI 	71H 			//012E 	2A71
		BSR 	STATUS,5 		//012F 	1A83
		STR 	FH 			//0130 	018F

		//;main.C: 288: OPTION = 0b00001000;
		LDWI 	8H 			//0131 	2A08
		STR 	1H 			//0132 	0181

		//;main.C: 289: DelayMs(40);
		LDWI 	28H 			//0133 	2A28
		LCALL 	27EH 			//0134 	327E

		//;main.C: 290: INTCON = 0;
		CLRR 	INTCON 			//0135 	010B

		//;main.C: 291: PORTA = PORTB = PORTC = PORTD = 0;
		CLRR 	8H 			//0136 	0108
		CLRR 	7H 			//0137 	0107
		CLRR 	6H 			//0138 	0106
		CLRR 	5H 			//0139 	0105

		//;main.C: 292: TRISA = 0B00000000; TRISB = 0B00000000;
		BSR 	STATUS,5 		//013A 	1A83
		CLRR 	5H 			//013B 	0105
		CLRR 	6H 			//013C 	0106

		//;main.C: 293: TRISC = 0B00000000; TRISD = 0B00101000;
		CLRR 	7H 			//013D 	0107
		LDWI 	28H 			//013E 	2A28
		STR 	8H 			//013F 	0188

		//;main.C: 295: TRISB |= (1 << 6);
		BSR 	6H,6 			//0140 	1B06

		//;main.C: 296: TRISC |= (1 << 1);
		BSR 	7H,1 			//0141 	1887

		//;main.C: 297: TRISC |= (1 << 5);
		BSR 	7H,5 			//0142 	1A87

		//;main.C: 298: MSCON1 |= 0X02;;
		BCR 	STATUS,5 		//0143 	1283
		BSR 	STATUS,6 		//0144 	1B03
		BSR 	1H,1 			//0145 	1881

		//;main.C: 299: WPUA = WPUB = WPUC = WPUD = 0;
		BSR 	STATUS,5 		//0146 	1A83
		BCR 	STATUS,6 		//0147 	1303
		CLRR 	17H 			//0148 	0117
		CLRR 	16H 			//0149 	0116
		CLRR 	15H 			//014A 	0115
		CLRR 	14H 			//014B 	0114

		//;main.C: 300: WPDA = 0; WPDC = WPDD = 0;
		CLRR 	10H 			//014C 	0110
		CLRR 	13H 			//014D 	0113
		CLRR 	12H 			//014E 	0112

		//;main.C: 304: WPDB = (1 << 6);
		LDWI 	40H 			//014F 	2A40
		STR 	11H 			//0150 	0191

		//;main.C: 305: WPDC = (1 << 1) | (1 << 5);
		LDWI 	22H 			//0151 	2A22
		STR 	12H 			//0152 	0192

		//;main.C: 307: MSCON1 &= ~0X02;;
		BCR 	STATUS,5 		//0153 	1283
		BSR 	STATUS,6 		//0154 	1B03
		BCR 	1H,1 			//0155 	1081
		RET		 					//0156 	0004

		//;main.C: 543: paired_remote_id = remote_id;
		LDR 	57H,0 			//0157 	0857
		BSR 	STATUS,5 		//0158 	1A83
		STR 	36H 			//0159 	01B6
		BCR 	STATUS,5 		//015A 	1283
		LDR 	56H,0 			//015B 	0856
		BSR 	STATUS,5 		//015C 	1A83
		STR 	35H 			//015D 	01B5
		BCR 	STATUS,5 		//015E 	1283
		LDR 	55H,0 			//015F 	0855
		BSR 	STATUS,5 		//0160 	1A83
		STR 	34H 			//0161 	01B4
		BCR 	STATUS,5 		//0162 	1283
		LDR 	54H,0 			//0163 	0854
		BSR 	STATUS,5 		//0164 	1A83
		STR 	33H 			//0165 	01B3

		//;main.C: 544: is_paired = 1;
		BCR 	STATUS,5 		//0166 	1283
		CLRR 	3CH 			//0167 	013C
		INCR	3CH,1 			//0168 	09BC

		//;main.C: 545: save_paired_remote(remote_id);
		LDR 	57H,0 			//0169 	0857
		STR 	53H 			//016A 	01D3
		LDR 	56H,0 			//016B 	0856
		STR 	52H 			//016C 	01D2
		LDR 	55H,0 			//016D 	0855
		STR 	51H 			//016E 	01D1
		LDR 	54H,0 			//016F 	0854
		STR 	50H 			//0170 	01D0
		LCALL 	301H 			//0171 	3301
		BCR 	PCLATH,5 		//0172 	128A
		BCR 	PCLATH,4 		//0173 	120A
		BCR 	PCLATH,3 		//0174 	118A

		//;main.C: 546: start_buzzer_seq(5);
		LDWI 	5H 			//0175 	2A05
		LCALL 	6C0H 			//0176 	36C0

		//;main.C: 549: PORTC &= ~(1 << 2); PORTA &= ~(1 << 7);
		BCR 	STATUS,5 		//0177 	1283
		BCR 	7H,2 			//0178 	1107

		//;main.C: 552: start_stop_state = 0;
		BCR 	5H,7 			//0179 	1385

		//;main.C: 555: actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 = 0
		//+                          ;
		//;main.C: 558: rf_running = 0; rf_speed = 3; rf_relay1 = 0; rf_relay2 = 0; rf_dirty = 0;
		//;main.C: 559: knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirty
		//+                           = 0;
		BCR 	PCLATH,5 		//017A 	128A
		BCR 	PCLATH,4 		//017B 	120A
		BSR 	PCLATH,3 		//017C 	198A
		LCALL 	632H 			//017D 	3632
		BCR 	PCLATH,5 		//017E 	128A
		BCR 	PCLATH,4 		//017F 	120A
		BCR 	PCLATH,3 		//0180 	118A

		//;main.C: 565: last_pin_speed = 0;
		//;main.C: 566: last_pin_running = 0;
		//;main.C: 567: knob_override_active = 1;
		BCR 	PCLATH,5 		//0181 	128A
		BCR 	PCLATH,4 		//0182 	120A
		BSR 	PCLATH,3 		//0183 	198A
		LCALL 	63FH 			//0184 	363F
		BCR 	PCLATH,5 		//0185 	128A
		BCR 	PCLATH,4 		//0186 	120A
		BCR 	PCLATH,3 		//0187 	118A

		//;main.C: 569: exit_pairing_mode();
		LJUMP 	70FH 			//0188 	3F0F

		//;main.C: 903: if (!factory_reset_check) return;
		BCR 	STATUS,5 		//0189 	1283
		BCR 	STATUS,6 		//018A 	1303
		LDR 	6BH,0 			//018B 	086B
		BTSC 	STATUS,2 		//018C 	1503
		RET		 					//018D 	0004

		//;main.C: 905: uint32_t now = millis_fast();
		BCR 	STATUS,5 		//018E 	1283
		LDR 	23H,0 			//018F 	0823
		STR 	50H 			//0190 	01D0
		LDR 	22H,0 			//0191 	0822
		STR 	4FH 			//0192 	01CF
		LDR 	21H,0 			//0193 	0821
		STR 	4EH 			//0194 	01CE
		LDR 	20H,0 			//0195 	0820
		STR 	4DH 			//0196 	01CD
		LDR 	50H,0 			//0197 	0850
		STR 	68H 			//0198 	01E8
		LDR 	4FH,0 			//0199 	084F
		STR 	67H 			//019A 	01E7
		LDR 	4EH,0 			//019B 	084E
		STR 	66H 			//019C 	01E6
		LDR 	4DH,0 			//019D 	084D
		STR 	65H 			//019E 	01E5

		//;main.C: 906: if (now < 500) return;
		LDR 	68H,0 			//019F 	0868
		BTSS 	STATUS,2 		//01A0 	1D03
		LJUMP 	1ADH 			//01A1 	39AD
		LDR 	67H,0 			//01A2 	0867
		BTSS 	STATUS,2 		//01A3 	1D03
		LJUMP 	1ADH 			//01A4 	39AD
		LDWI 	1H 			//01A5 	2A01
		SUBWR 	66H,0 			//01A6 	0C66
		BTSS 	STATUS,2 		//01A7 	1D03
		LJUMP 	1ABH 			//01A8 	39AB
		LDWI 	F4H 			//01A9 	2AF4
		SUBWR 	65H,0 			//01AA 	0C65
		BTSS 	STATUS,0 		//01AB 	1C03
		RET		 					//01AC 	0004

		//;main.C: 908: if (now > 5000) {
		LDR 	68H,0 			//01AD 	0868
		BTSS 	STATUS,2 		//01AE 	1D03
		LJUMP 	1BBH 			//01AF 	39BB
		LDR 	67H,0 			//01B0 	0867
		BTSS 	STATUS,2 		//01B1 	1D03
		LJUMP 	1BBH 			//01B2 	39BB
		LDWI 	13H 			//01B3 	2A13
		SUBWR 	66H,0 			//01B4 	0C66
		BTSS 	STATUS,2 		//01B5 	1D03
		LJUMP 	1B9H 			//01B6 	39B9
		LDWI 	89H 			//01B7 	2A89
		SUBWR 	65H,0 			//01B8 	0C65
		BTSS 	STATUS,0 		//01B9 	1C03
		LJUMP 	1BDH 			//01BA 	39BD

		//;main.C: 909: factory_reset_check = 0;
		CLRR 	6BH 			//01BB 	016B
		RET		 					//01BC 	0004

		//;main.C: 911: }
		//;main.C: 913: GIE = 0;
		BCR 	INTCON,7 		//01BD 	138B

		//;main.C: 914: unsigned char got_msg = (msg_complete && RF_ProcessReceivedMessage() && (c
		//+                          ode != 0));
		CLRR 	63H 			//01BE 	0163
		LDR 	4CH,0 			//01BF 	084C
		BTSC 	STATUS,2 		//01C0 	1503
		LJUMP 	1D1H 			//01C1 	39D1
		LCALL 	29FH 			//01C2 	329F
		BCR 	PCLATH,5 		//01C3 	128A
		BCR 	PCLATH,4 		//01C4 	120A
		BCR 	PCLATH,3 		//01C5 	118A
		XORWI 	0H 			//01C6 	2600
		BTSC 	STATUS,2 		//01C7 	1503
		LJUMP 	1D1H 			//01C8 	39D1
		LDR 	27H,0 			//01C9 	0827
		IORWR 	26H,0 			//01CA 	0326
		IORWR 	25H,0 			//01CB 	0325
		IORWR 	24H,0 			//01CC 	0324
		BTSC 	STATUS,2 		//01CD 	1503
		LJUMP 	1D1H 			//01CE 	39D1
		CLRR 	63H 			//01CF 	0163
		INCR	63H,1 			//01D0 	09E3
		LDR 	63H,0 			//01D1 	0863
		STR 	69H 			//01D2 	01E9

		//;main.C: 915: unsigned long rf_code = got_msg ? code : 0;
		LDR 	69H,0 			//01D3 	0869
		BTSS 	STATUS,2 		//01D4 	1D03
		LJUMP 	1DBH 			//01D5 	39DB
		CLRR 	5EH 			//01D6 	015E
		CLRR 	5FH 			//01D7 	015F
		CLRR 	60H 			//01D8 	0160
		CLRR 	61H 			//01D9 	0161
		LJUMP 	1E3H 			//01DA 	39E3
		LDR 	27H,0 			//01DB 	0827
		STR 	61H 			//01DC 	01E1
		LDR 	26H,0 			//01DD 	0826
		STR 	60H 			//01DE 	01E0
		LDR 	25H,0 			//01DF 	0825
		STR 	5FH 			//01E0 	01DF
		LDR 	24H,0 			//01E1 	0824
		STR 	5EH 			//01E2 	01DE

		//;main.C: 916: GIE = 1;
		BSR 	INTCON,7 		//01E3 	1B8B

		//;main.C: 918: if (!got_msg) return;
		LDR 	69H,0 			//01E4 	0869
		BTSC 	STATUS,2 		//01E5 	1503
		RET		 					//01E6 	0004

		//;main.C: 921: factory_reset_check = 0;
		CLRR 	6BH 			//01E7 	016B

		//;main.C: 923: uint32_t hold_start = millis_fast();
		BCR 	STATUS,5 		//01E8 	1283
		LDR 	23H,0 			//01E9 	0823
		STR 	50H 			//01EA 	01D0
		LDR 	22H,0 			//01EB 	0822
		STR 	4FH 			//01EC 	01CF
		LDR 	21H,0 			//01ED 	0821
		STR 	4EH 			//01EE 	01CE
		LDR 	20H,0 			//01EF 	0820
		STR 	4DH 			//01F0 	01CD
		LDR 	50H,0 			//01F1 	0850
		STR 	5DH 			//01F2 	01DD
		LDR 	4FH,0 			//01F3 	084F
		STR 	5CH 			//01F4 	01DC
		LDR 	4EH,0 			//01F5 	084E
		STR 	5BH 			//01F6 	01DB
		LDR 	4DH,0 			//01F7 	084D
		STR 	5AH 			//01F8 	01DA

		//;main.C: 924: while ((millis_fast() - hold_start) < 5000) {
		BCR 	STATUS,5 		//01F9 	1283
		LDR 	23H,0 			//01FA 	0823
		STR 	50H 			//01FB 	01D0
		LDR 	22H,0 			//01FC 	0822
		STR 	4FH 			//01FD 	01CF
		LDR 	21H,0 			//01FE 	0821
		STR 	4EH 			//01FF 	01CE
		LDR 	20H,0 			//0200 	0820
		STR 	4DH 			//0201 	01CD
		LDR 	5AH,0 			//0202 	085A
		SUBWR 	4DH,0 			//0203 	0C4D
		STR 	56H 			//0204 	01D6
		LDR 	4EH,0 			//0205 	084E
		STR 	57H 			//0206 	01D7
		LDR 	5BH,0 			//0207 	085B
		BTSS 	STATUS,0 		//0208 	1C03
		INCRSZ 	5BH,0 		//0209 	0A5B
		SUBWR 	57H,1 			//020A 	0CD7
		BCR 	STATUS,5 		//020B 	1283
		BCR 	STATUS,6 		//020C 	1303
		LDR 	4FH,0 			//020D 	084F
		STR 	58H 			//020E 	01D8
		LDR 	5CH,0 			//020F 	085C
		BTSS 	STATUS,0 		//0210 	1C03
		INCRSZ 	5CH,0 		//0211 	0A5C
		SUBWR 	58H,1 			//0212 	0CD8
		BCR 	STATUS,5 		//0213 	1283
		BCR 	STATUS,6 		//0214 	1303
		LDR 	50H,0 			//0215 	0850
		STR 	59H 			//0216 	01D9
		LDR 	5DH,0 			//0217 	085D
		BTSS 	STATUS,0 		//0218 	1C03
		INCRSZ 	5DH,0 		//0219 	0A5D
		SUBWR 	59H,1 			//021A 	0CD9
		BCR 	STATUS,5 		//021B 	1283
		BCR 	STATUS,6 		//021C 	1303
		LDR 	59H,0 			//021D 	0859
		BTSS 	STATUS,2 		//021E 	1D03
		LJUMP 	253H 			//021F 	3A53
		LDR 	58H,0 			//0220 	0858
		BTSS 	STATUS,2 		//0221 	1D03
		LJUMP 	253H 			//0222 	3A53
		LDWI 	13H 			//0223 	2A13
		SUBWR 	57H,0 			//0224 	0C57
		BTSS 	STATUS,2 		//0225 	1D03
		LJUMP 	229H 			//0226 	3A29
		LDWI 	88H 			//0227 	2A88
		SUBWR 	56H,0 			//0228 	0C56
		BTSC 	STATUS,0 		//0229 	1403
		LJUMP 	253H 			//022A 	3A53
		CLRWDT	 			//022B 	0001

		//;main.C: 926: GIE = 0;
		BCR 	INTCON,7 		//022C 	138B

		//;main.C: 927: unsigned char still_held = (msg_complete && RF_ProcessReceivedMessage() &&
		//+                           (code == rf_code));
		BCR 	STATUS,5 		//022D 	1283
		BCR 	STATUS,6 		//022E 	1303
		CLRR 	64H 			//022F 	0164
		LDR 	4CH,0 			//0230 	084C
		BTSC 	STATUS,2 		//0231 	1503
		LJUMP 	24CH 			//0232 	3A4C
		LCALL 	29FH 			//0233 	329F
		BCR 	PCLATH,5 		//0234 	128A
		BCR 	PCLATH,4 		//0235 	120A
		BCR 	PCLATH,3 		//0236 	118A
		XORWI 	0H 			//0237 	2600
		BTSC 	STATUS,2 		//0238 	1503
		LJUMP 	24CH 			//0239 	3A4C
		LDR 	61H,0 			//023A 	0861
		XORWR 	27H,0 			//023B 	0427
		BTSS 	STATUS,2 		//023C 	1D03
		LJUMP 	248H 			//023D 	3A48
		LDR 	60H,0 			//023E 	0860
		XORWR 	26H,0 			//023F 	0426
		BTSS 	STATUS,2 		//0240 	1D03
		LJUMP 	248H 			//0241 	3A48
		LDR 	5FH,0 			//0242 	085F
		XORWR 	25H,0 			//0243 	0425
		BTSS 	STATUS,2 		//0244 	1D03
		LJUMP 	248H 			//0245 	3A48
		LDR 	5EH,0 			//0246 	085E
		XORWR 	24H,0 			//0247 	0424
		BTSS 	STATUS,2 		//0248 	1D03
		LJUMP 	24CH 			//0249 	3A4C
		CLRR 	64H 			//024A 	0164
		INCR	64H,1 			//024B 	09E4
		LDR 	64H,0 			//024C 	0864
		STR 	62H 			//024D 	01E2

		//;main.C: 928: GIE = 1;
		BSR 	INTCON,7 		//024E 	1B8B

		//;main.C: 929: if (!still_held) return;
		LDR 	62H,0 			//024F 	0862
		BTSC 	STATUS,2 		//0250 	1503
		RET		 					//0251 	0004
		LJUMP 	1F9H 			//0252 	39F9

		//;main.C: 930: }
		//;main.C: 933: unpair_remote();
		LCALL 	2F8H 			//0253 	32F8

		//;main.C: 936: actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 = 0
		//+                          ;
		BCR 	STATUS,5 		//0254 	1283

		//;main.C: 939: rf_running = 0; rf_speed = 3; rf_relay1 = 0; rf_relay2 = 0; rf_dirty = 0;
		//;main.C: 940: knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirty
		//+                           = 0;
		BCR 	PCLATH,5 		//0255 	128A
		BCR 	PCLATH,4 		//0256 	120A
		BSR 	PCLATH,3 		//0257 	198A
		LCALL 	632H 			//0258 	3632
		BCR 	PCLATH,5 		//0259 	128A
		BCR 	PCLATH,4 		//025A 	120A
		BCR 	PCLATH,3 		//025B 	118A
		LDWI 	7H 			//025C 	2A07

		//;main.C: 943: relay1_state = 0; relay2_state = 0; start_stop_state = 0;
		//;main.C: 945: last_pin_speed = 0;
		//;main.C: 946: last_pin_running = 0;
		//;main.C: 947: knob_override_active = 1;
		BCR 	PCLATH,5 		//025D 	128A
		BCR 	PCLATH,4 		//025E 	120A
		BSR 	PCLATH,3 		//025F 	198A
		LCALL 	63FH 			//0260 	363F
		BCR 	PCLATH,5 		//0261 	128A
		BCR 	PCLATH,4 		//0262 	120A
		BCR 	PCLATH,3 		//0263 	118A

		//;main.C: 949: start_buzzer_seq(7);
		LCALL 	6C0H 			//0264 	36C0
		BCR 	PCLATH,5 		//0265 	128A
		BCR 	PCLATH,4 		//0266 	120A
		BCR 	PCLATH,3 		//0267 	118A

		//;main.C: 951: unsigned char i;
		//;main.C: 952: for (i = 0; i < 5; i++) {
		BCR 	STATUS,5 		//0268 	1283
		CLRR 	6AH 			//0269 	016A

		//;main.C: 953: PORTC |= (1 << 2); DelayMs(100);
		BSR 	7H,2 			//026A 	1907
		LDWI 	64H 			//026B 	2A64
		LCALL 	27EH 			//026C 	327E
		BCR 	PCLATH,5 		//026D 	128A
		BCR 	PCLATH,4 		//026E 	120A
		BCR 	PCLATH,3 		//026F 	118A

		//;main.C: 954: PORTC &= ~(1 << 2);
		BCR 	7H,2 			//0270 	1107

		//;main.C: 955: PORTA |= (1 << 7); DelayMs(100);
		BSR 	5H,7 			//0271 	1B85
		LDWI 	64H 			//0272 	2A64
		LCALL 	27EH 			//0273 	327E
		BCR 	PCLATH,5 		//0274 	128A
		BCR 	PCLATH,4 		//0275 	120A
		BCR 	PCLATH,3 		//0276 	118A

		//;main.C: 956: PORTA &= ~(1 << 7);
		BCR 	5H,7 			//0277 	1385
		LDWI 	5H 			//0278 	2A05
		INCR	6AH,1 			//0279 	09EA
		SUBWR 	6AH,0 			//027A 	0C6A
		BTSC 	STATUS,0 		//027B 	1403
		RET		 					//027C 	0004
		LJUMP 	26AH 			//027D 	3A6A
		BCR 	STATUS,5 		//027E 	1283
		STR 	4FH 			//027F 	01CF

		//;main.C: 236: unsigned char i, j;
		//;main.C: 237: for (i = 0; i < time; i++)
		CLRR 	50H 			//0280 	0150
		LDR 	4FH,0 			//0281 	084F
		SUBWR 	50H,0 			//0282 	0C50
		BTSC 	STATUS,0 		//0283 	1403
		RET		 					//0284 	0004

		//;main.C: 238: for (j = 0; j < 5; j++)
		CLRR 	51H 			//0285 	0151

		//;main.C: 239: DelayUs(197);
		LDWI 	C5H 			//0286 	2AC5
		STR 	4DH 			//0287 	01CD
		CLRR 	4EH 			//0288 	014E
		LJUMP 	28BH 			//0289 	3A8B
		NOP		 					//028A 	0000
		LDWI 	1H 			//028B 	2A01
		BCR 	STATUS,5 		//028C 	1283
		BCR 	STATUS,6 		//028D 	1303
		SUBWR 	4DH,1 			//028E 	0CCD
		BTSS 	STATUS,0 		//028F 	1C03
		DECR 	4EH,1 			//0290 	0DCE
		INCRSZ 	4DH,0 		//0291 	0A4D
		LJUMP 	28AH 			//0292 	3A8A
		INCR	4EH,0 			//0293 	094E
		BTSS 	STATUS,2 		//0294 	1D03
		LJUMP 	28AH 			//0295 	3A8A
		LJUMP 	298H 			//0296 	3A98
		LJUMP 	28AH 			//0297 	3A8A
		LDWI 	5H 			//0298 	2A05
		INCR	51H,1 			//0299 	09D1
		SUBWR 	51H,0 			//029A 	0C51
		BTSS 	STATUS,0 		//029B 	1C03
		LJUMP 	286H 			//029C 	3A86
		INCR	50H,1 			//029D 	09D0
		LJUMP 	281H 			//029E 	3A81

		//;rf.c: 80: unsigned char i;
		//;rf.c: 83: if ((msg_complete) && (rf_byte_count >= 3) && (rf_byte_count <= 5)) {
		LDR 	4CH,0 			//029F 	084C
		BTSC 	STATUS,2 		//02A0 	1503
		RETW 	0H 			//02A1 	2100
		LDWI 	3H 			//02A2 	2A03
		SUBWR 	33H,0 			//02A3 	0C33
		BTSS 	STATUS,0 		//02A4 	1C03
		RETW 	0H 			//02A5 	2100
		LDWI 	6H 			//02A6 	2A06
		SUBWR 	33H,0 			//02A7 	0C33
		BTSC 	STATUS,0 		//02A8 	1403
		RETW 	0H 			//02A9 	2100

		//;rf.c: 85: if (invert_flag) {
		LDR 	30H,0 			//02AA 	0830
		BTSC 	STATUS,2 		//02AB 	1503
		LJUMP 	2BFH 			//02AC 	3ABF

		//;rf.c: 86: for (i = 0; i < rf_byte_count; i++) {
		CLRR 	55H 			//02AD 	0155
		LDR 	33H,0 			//02AE 	0833
		SUBWR 	55H,0 			//02AF 	0C55
		BTSC 	STATUS,0 		//02B0 	1403
		LJUMP 	2BFH 			//02B1 	3ABF

		//;rf.c: 87: rf_message[i] = ~rf_message[i];
		LDR 	55H,0 			//02B2 	0855
		ADDWI 	AAH 			//02B3 	27AA
		STR 	FSR 			//02B4 	0184
		BCR 	STATUS,7 		//02B5 	1383
		COMR 	INDF,0 			//02B6 	0F00
		STR 	4DH 			//02B7 	01CD
		LDR 	55H,0 			//02B8 	0855
		ADDWI 	AAH 			//02B9 	27AA
		STR 	FSR 			//02BA 	0184
		LDR 	4DH,0 			//02BB 	084D
		STR 	INDF 			//02BC 	0180
		INCR	55H,1 			//02BD 	09D5
		LJUMP 	2AEH 			//02BE 	3AAE

		//;rf.c: 88: }
		//;rf.c: 89: }
		//;rf.c: 92: code = 0;
		CLRR 	24H 			//02BF 	0124
		CLRR 	25H 			//02C0 	0125
		CLRR 	26H 			//02C1 	0126
		CLRR 	27H 			//02C2 	0127

		//;rf.c: 93: for (i = 0; i < rf_byte_count && i < 4; i++) {
		CLRR 	55H 			//02C3 	0155
		LJUMP 	2F2H 			//02C4 	3AF2
		LDWI 	4H 			//02C5 	2A04
		SUBWR 	55H,0 			//02C6 	0C55
		BTSC 	STATUS,0 		//02C7 	1403
		LJUMP 	2F6H 			//02C8 	3AF6

		//;rf.c: 94: code = (code << 8) | rf_message[i];
		LDR 	55H,0 			//02C9 	0855
		ADDWI 	AAH 			//02CA 	27AA
		STR 	FSR 			//02CB 	0184
		BCR 	STATUS,7 		//02CC 	1383
		LDR 	INDF,0 			//02CD 	0800
		STR 	4DH 			//02CE 	01CD
		CLRR 	4EH 			//02CF 	014E
		CLRR 	4FH 			//02D0 	014F
		CLRR 	50H 			//02D1 	0150
		LDR 	24H,0 			//02D2 	0824
		STR 	51H 			//02D3 	01D1
		LDR 	25H,0 			//02D4 	0825
		STR 	52H 			//02D5 	01D2
		LDR 	26H,0 			//02D6 	0826
		STR 	53H 			//02D7 	01D3
		LDR 	27H,0 			//02D8 	0827
		STR 	54H 			//02D9 	01D4
		LDR 	53H,0 			//02DA 	0853
		STR 	54H 			//02DB 	01D4
		LDR 	52H,0 			//02DC 	0852
		STR 	53H 			//02DD 	01D3
		LDR 	51H,0 			//02DE 	0851
		STR 	52H 			//02DF 	01D2
		CLRR 	51H 			//02E0 	0151
		LDR 	51H,0 			//02E1 	0851
		IORWR 	4DH,1 			//02E2 	03CD
		LDR 	52H,0 			//02E3 	0852
		IORWR 	4EH,1 			//02E4 	03CE
		LDR 	53H,0 			//02E5 	0853
		IORWR 	4FH,1 			//02E6 	03CF
		LDR 	54H,0 			//02E7 	0854
		IORWR 	50H,1 			//02E8 	03D0
		LDR 	50H,0 			//02E9 	0850
		STR 	27H 			//02EA 	01A7
		LDR 	4FH,0 			//02EB 	084F
		STR 	26H 			//02EC 	01A6
		LDR 	4EH,0 			//02ED 	084E
		STR 	25H 			//02EE 	01A5
		LDR 	4DH,0 			//02EF 	084D
		STR 	24H 			//02F0 	01A4
		INCR	55H,1 			//02F1 	09D5
		LDR 	33H,0 			//02F2 	0833
		SUBWR 	55H,0 			//02F3 	0C55
		BTSS 	STATUS,0 		//02F4 	1C03
		LJUMP 	2C5H 			//02F5 	3AC5

		//;rf.c: 95: }
		//;rf.c: 97: msg_complete = 0;
		CLRR 	4CH 			//02F6 	014C

		//;rf.c: 98: return 1;
		RETW 	1H 			//02F7 	2101

		//;rf.c: 99: }
		//;rf.c: 100: return 0;
		LDWI 	0H 			//02F8 	2A00

		//;main.C: 279: EEPROM_Write_Fast(0x00, 0x00);
		CLRR 	4DH 			//02F9 	014D
		LCALL 	320H 			//02FA 	3320
		BCR 	PCLATH,5 		//02FB 	128A
		BCR 	PCLATH,4 		//02FC 	120A
		BCR 	PCLATH,3 		//02FD 	118A

		//;main.C: 280: is_paired = 0; paired_remote_id = 0;
		BCR 	STATUS,5 		//02FE 	1283
		BCR 	STATUS,6 		//02FF 	1303
		LJUMP 	3B5H 			//0300 	3BB5

		//;main.C: 260: EEPROM_Write_Fast(0x00, 0xA5);
		LDWI 	A5H 			//0301 	2AA5
		STR 	4DH 			//0302 	01CD
		LDWI 	0H 			//0303 	2A00
		LCALL 	320H 			//0304 	3320
		BCR 	PCLATH,5 		//0305 	128A
		BCR 	PCLATH,4 		//0306 	120A
		BCR 	PCLATH,3 		//0307 	118A

		//;main.C: 261: EEPROM_Write_Fast(0x01 + 0, (unsigned char)(remote_id >> 16));
		BCR 	STATUS,5 		//0308 	1283
		BCR 	STATUS,6 		//0309 	1303
		LDR 	52H,0 			//030A 	0852
		STR 	4DH 			//030B 	01CD
		LDWI 	1H 			//030C 	2A01
		LCALL 	320H 			//030D 	3320
		BCR 	PCLATH,5 		//030E 	128A
		BCR 	PCLATH,4 		//030F 	120A
		BCR 	PCLATH,3 		//0310 	118A

		//;main.C: 262: EEPROM_Write_Fast(0x01 + 1, (unsigned char)(remote_id >> 8));
		BCR 	STATUS,5 		//0311 	1283
		BCR 	STATUS,6 		//0312 	1303
		LDR 	51H,0 			//0313 	0851
		STR 	4DH 			//0314 	01CD
		LDWI 	2H 			//0315 	2A02
		LCALL 	320H 			//0316 	3320
		BCR 	PCLATH,5 		//0317 	128A
		BCR 	PCLATH,4 		//0318 	120A
		BCR 	PCLATH,3 		//0319 	118A

		//;main.C: 263: EEPROM_Write_Fast(0x01 + 2, (unsigned char)(remote_id));
		BCR 	STATUS,5 		//031A 	1283
		BCR 	STATUS,6 		//031B 	1303
		LDR 	50H,0 			//031C 	0850
		STR 	4DH 			//031D 	01CD
		LDWI 	3H 			//031E 	2A03
		LJUMP 	320H 			//031F 	3B20
		STR 	4EH 			//0320 	01CE

		//;main.C: 250: unsigned char gie_state = GIE;
		LDWI 	0H 			//0321 	2A00
		BTSC 	INTCON,7 		//0322 	178B
		LDWI 	1H 			//0323 	2A01
		STR 	4FH 			//0324 	01CF

		//;main.C: 251: GIE = 0;
		BCR 	INTCON,7 		//0325 	138B

		//;main.C: 252: EEADR = address; EEDAT = data; EEIF = 0;
		LDR 	4EH,0 			//0326 	084E
		BSR 	STATUS,5 		//0327 	1A83
		STR 	1BH 			//0328 	019B
		BCR 	STATUS,5 		//0329 	1283
		LDR 	4DH,0 			//032A 	084D
		BSR 	STATUS,5 		//032B 	1A83
		STR 	1AH 			//032C 	019A
		BCR 	STATUS,5 		//032D 	1283
		BCR 	CH,7 			//032E 	138C

		//;main.C: 253: EECON1 |= 0x34; WR = 1;
		LDWI 	34H 			//032F 	2A34
		BSR 	STATUS,5 		//0330 	1A83
		IORWR 	1CH,1 			//0331 	039C
		BSR 	1DH,0 			//0332 	181D

		//;main.C: 254: __nop(); __nop(); __nop(); __nop();
		NOP		 					//0333 	0000
		NOP		 					//0334 	0000
		NOP		 					//0335 	0000
		NOP		 					//0336 	0000

		//;main.C: 255: while (WR);
		BSR 	STATUS,5 		//0337 	1A83
		BCR 	STATUS,6 		//0338 	1303
		BTSC 	1DH,0 			//0339 	141D
		LJUMP 	337H 			//033A 	3B37

		//;main.C: 256: GIE = gie_state;
		BCR 	STATUS,5 		//033B 	1283
		BTSS 	4FH,0 			//033C 	1C4F
		LJUMP 	340H 			//033D 	3B40
		BSR 	INTCON,7 		//033E 	1B8B
		RET		 					//033F 	0004
		BCR 	INTCON,7 		//0340 	138B
		RET		 					//0341 	0004

		//;main.C: 267: if (EEPROM_Read_Fast(0x00) == 0xA5) {
		LDWI 	0H 			//0342 	2A00
		BCR 	STATUS,5 		//0343 	1283
		STR 	4DH 			//0344 	01CD

		//;main.C: 246: EEADR = address; RD = 1; __nop(); __nop(); return EEDAT;
		LDR 	4DH,0 			//0345 	084D
		BSR 	STATUS,5 		//0346 	1A83
		STR 	1BH 			//0347 	019B
		BSR 	1CH,0 			//0348 	181C
		NOP		 					//0349 	0000
		NOP		 					//034A 	0000
		BSR 	STATUS,5 		//034B 	1A83
		BCR 	STATUS,6 		//034C 	1303
		LDR 	1AH,0 			//034D 	081A
		XORWI 	A5H 			//034E 	26A5
		BTSS 	STATUS,2 		//034F 	1D03
		LJUMP 	3A4H 			//0350 	3BA4
		LDWI 	1H 			//0351 	2A01

		//;main.C: 268: paired_remote_id = 0;
		CLRR 	33H 			//0352 	0133
		CLRR 	34H 			//0353 	0134
		CLRR 	35H 			//0354 	0135
		CLRR 	36H 			//0355 	0136

		//;main.C: 269: paired_remote_id |= ((unsigned long)EEPROM_Read_Fast(0x01 + 0) << 16);
		BCR 	STATUS,5 		//0356 	1283
		STR 	4DH 			//0357 	01CD

		//;main.C: 246: EEADR = address; RD = 1; __nop(); __nop(); return EEDAT;
		LDR 	4DH,0 			//0358 	084D
		BSR 	STATUS,5 		//0359 	1A83
		STR 	1BH 			//035A 	019B
		BSR 	1CH,0 			//035B 	181C
		NOP		 					//035C 	0000
		NOP		 					//035D 	0000
		BSR 	STATUS,5 		//035E 	1A83
		BCR 	STATUS,6 		//035F 	1303
		LDR 	1AH,0 			//0360 	081A
		BCR 	STATUS,5 		//0361 	1283
		STR 	4EH 			//0362 	01CE
		CLRR 	4FH 			//0363 	014F
		CLRR 	50H 			//0364 	0150
		CLRR 	51H 			//0365 	0151
		LDR 	4FH,0 			//0366 	084F
		STR 	51H 			//0367 	01D1
		LDR 	4EH,0 			//0368 	084E
		STR 	50H 			//0369 	01D0
		CLRR 	4FH 			//036A 	014F
		CLRR 	4EH 			//036B 	014E
		LDR 	4EH,0 			//036C 	084E
		LCALL 	3A6H 			//036D 	33A6
		BCR 	PCLATH,5 		//036E 	128A
		BCR 	PCLATH,4 		//036F 	120A
		BCR 	PCLATH,3 		//0370 	118A

		//;main.C: 270: paired_remote_id |= ((unsigned long)EEPROM_Read_Fast(0x01 + 1) << 8);
		LDWI 	2H 			//0371 	2A02
		BCR 	STATUS,5 		//0372 	1283
		STR 	4DH 			//0373 	01CD

		//;main.C: 246: EEADR = address; RD = 1; __nop(); __nop(); return EEDAT;
		LDR 	4DH,0 			//0374 	084D
		BSR 	STATUS,5 		//0375 	1A83
		STR 	1BH 			//0376 	019B
		BSR 	1CH,0 			//0377 	181C
		NOP		 					//0378 	0000
		NOP		 					//0379 	0000
		BSR 	STATUS,5 		//037A 	1A83
		BCR 	STATUS,6 		//037B 	1303
		LDR 	1AH,0 			//037C 	081A
		BCR 	STATUS,5 		//037D 	1283
		STR 	4EH 			//037E 	01CE
		CLRR 	4FH 			//037F 	014F
		CLRR 	50H 			//0380 	0150
		CLRR 	51H 			//0381 	0151
		LDR 	50H,0 			//0382 	0850
		STR 	51H 			//0383 	01D1
		LDR 	4FH,0 			//0384 	084F
		STR 	50H 			//0385 	01D0
		LDR 	4EH,0 			//0386 	084E
		STR 	4FH 			//0387 	01CF
		CLRR 	4EH 			//0388 	014E
		LDR 	4EH,0 			//0389 	084E
		LCALL 	3A6H 			//038A 	33A6
		BCR 	PCLATH,5 		//038B 	128A
		BCR 	PCLATH,4 		//038C 	120A
		BCR 	PCLATH,3 		//038D 	118A

		//;main.C: 271: paired_remote_id |= ((unsigned long)EEPROM_Read_Fast(0x01 + 2));
		LDWI 	3H 			//038E 	2A03
		BCR 	STATUS,5 		//038F 	1283
		STR 	4DH 			//0390 	01CD

		//;main.C: 246: EEADR = address; RD = 1; __nop(); __nop(); return EEDAT;
		LDR 	4DH,0 			//0391 	084D
		BSR 	STATUS,5 		//0392 	1A83
		STR 	1BH 			//0393 	019B
		BSR 	1CH,0 			//0394 	181C
		NOP		 					//0395 	0000
		NOP		 					//0396 	0000
		BSR 	STATUS,5 		//0397 	1A83
		BCR 	STATUS,6 		//0398 	1303
		LDR 	1AH,0 			//0399 	081A
		BCR 	STATUS,5 		//039A 	1283
		STR 	4EH 			//039B 	01CE
		CLRR 	4FH 			//039C 	014F
		CLRR 	50H 			//039D 	0150
		CLRR 	51H 			//039E 	0151
		LCALL 	3A6H 			//039F 	33A6

		//;main.C: 272: is_paired = 1;
		BCR 	STATUS,5 		//03A0 	1283
		CLRR 	3CH 			//03A1 	013C
		INCR	3CH,1 			//03A2 	09BC

		//;main.C: 273: } else {
		RET		 					//03A3 	0004

		//;main.C: 274: is_paired = 0; paired_remote_id = 0;
		BCR 	STATUS,5 		//03A4 	1283
		LJUMP 	3B5H 			//03A5 	3BB5
		BSR 	STATUS,5 		//03A6 	1A83
		IORWR 	33H,1 			//03A7 	03B3
		BCR 	STATUS,5 		//03A8 	1283
		LDR 	4FH,0 			//03A9 	084F
		BSR 	STATUS,5 		//03AA 	1A83
		IORWR 	34H,1 			//03AB 	03B4
		BCR 	STATUS,5 		//03AC 	1283
		LDR 	50H,0 			//03AD 	0850
		BSR 	STATUS,5 		//03AE 	1A83
		IORWR 	35H,1 			//03AF 	03B5
		BCR 	STATUS,5 		//03B0 	1283
		LDR 	51H,0 			//03B1 	0851
		BSR 	STATUS,5 		//03B2 	1A83
		IORWR 	36H,1 			//03B3 	03B6
		RET		 					//03B4 	0004
		CLRR 	3CH 			//03B5 	013C
		BSR 	STATUS,5 		//03B6 	1A83
		CLRR 	33H 			//03B7 	0133
		CLRR 	34H 			//03B8 	0134
		CLRR 	35H 			//03B9 	0135
		CLRR 	36H 			//03BA 	0136
		RET		 					//03BB 	0004

		//;main.C: 597: if (!RF_ProcessReceivedMessage()) return;
		LCALL 	29FH 			//03BC 	329F
		BCR 	PCLATH,5 		//03BD 	128A
		BCR 	PCLATH,4 		//03BE 	120A
		BCR 	PCLATH,3 		//03BF 	118A
		XORWI 	0H 			//03C0 	2600
		BTSC 	STATUS,2 		//03C1 	1503
		RET		 					//03C2 	0004

		//;main.C: 599: unsigned long rf_code = code;
		LDR 	27H,0 			//03C3 	0827
		STR 	66H 			//03C4 	01E6
		LDR 	26H,0 			//03C5 	0826
		STR 	65H 			//03C6 	01E5
		LDR 	25H,0 			//03C7 	0825
		STR 	64H 			//03C8 	01E4
		LDR 	24H,0 			//03C9 	0824
		STR 	63H 			//03CA 	01E3

		//;main.C: 600: if (rf_code == 0) return;
		LDR 	66H,0 			//03CB 	0866
		IORWR 	65H,0 			//03CC 	0365
		IORWR 	64H,0 			//03CD 	0364
		IORWR 	63H,0 			//03CE 	0363
		BTSC 	STATUS,2 		//03CF 	1503
		RET		 					//03D0 	0004

		//;main.C: 602: uint32_t now = milliseconds;
		LDR 	23H,0 			//03D1 	0823
		STR 	6AH 			//03D2 	01EA
		LDR 	22H,0 			//03D3 	0822
		STR 	69H 			//03D4 	01E9
		LDR 	21H,0 			//03D5 	0821
		STR 	68H 			//03D6 	01E8
		LDR 	20H,0 			//03D7 	0820
		STR 	67H 			//03D8 	01E7

		//;main.C: 603: unsigned long remote_id = (rf_code >> 12) & 0xFFFFF;
		LDR 	63H,0 			//03D9 	0863
		STR 	58H 			//03DA 	01D8
		LDR 	64H,0 			//03DB 	0864
		STR 	59H 			//03DC 	01D9
		LDR 	65H,0 			//03DD 	0865
		STR 	5AH 			//03DE 	01DA
		LDR 	66H,0 			//03DF 	0866
		STR 	5BH 			//03E0 	01DB
		LDWI 	CH 			//03E1 	2A0C
		BCR 	STATUS,0 		//03E2 	1003
		RRR	5BH,1 			//03E3 	06DB
		RRR	5AH,1 			//03E4 	06DA
		RRR	59H,1 			//03E5 	06D9
		RRR	58H,1 			//03E6 	06D8
		ADDWI 	FFH 			//03E7 	27FF
		BTSS 	STATUS,2 		//03E8 	1D03
		LJUMP 	3E2H 			//03E9 	3BE2
		LDR 	5BH,0 			//03EA 	085B
		STR 	5FH 			//03EB 	01DF
		LDR 	5AH,0 			//03EC 	085A
		STR 	5EH 			//03ED 	01DE
		LDR 	59H,0 			//03EE 	0859
		STR 	5DH 			//03EF 	01DD
		LDR 	58H,0 			//03F0 	0858
		STR 	5CH 			//03F1 	01DC
		LDWI 	FFH 			//03F2 	2AFF
		ANDWR 	5CH,1 			//03F3 	02DC
		ANDWR 	5DH,1 			//03F4 	02DD
		LDWI 	FH 			//03F5 	2A0F
		ANDWR 	5EH,1 			//03F6 	02DE
		CLRR 	5FH 			//03F7 	015F

		//;main.C: 604: unsigned int button = rf_code & 0xFFF;
		LDR 	63H,0 			//03F8 	0863
		STR 	61H 			//03F9 	01E1
		LDWI 	FH 			//03FA 	2A0F
		ANDWR 	64H,0 			//03FB 	0264
		STR 	62H 			//03FC 	01E2

		//;main.C: 607: if (button == 0xC08) {
		LDWI 	8H 			//03FD 	2A08
		XORWR 	61H,0 			//03FE 	0461
		LDWI 	CH 			//03FF 	2A0C
		BTSC 	STATUS,2 		//0400 	1503
		XORWR 	62H,0 			//0401 	0462
		BTSS 	STATUS,2 		//0402 	1D03
		LJUMP 	45EH 			//0403 	3C5E

		//;main.C: 608: if (pairing_state == 0) {
		LDR 	3DH,0 			//0404 	083D
		BTSS 	STATUS,2 		//0405 	1D03
		LJUMP 	41BH 			//0406 	3C1B

		//;main.C: 609: pairing_state = 1;
		CLRR 	3DH 			//0407 	013D
		INCR	3DH,1 			//0408 	09BD

		//;main.C: 610: pairing_detect_start = now;
		LDR 	6AH,0 			//0409 	086A
		BSR 	STATUS,5 		//040A 	1A83
		STR 	3EH 			//040B 	01BE
		BCR 	STATUS,5 		//040C 	1283
		LDR 	69H,0 			//040D 	0869
		BSR 	STATUS,5 		//040E 	1A83
		STR 	3DH 			//040F 	01BD
		BCR 	STATUS,5 		//0410 	1283
		LDR 	68H,0 			//0411 	0868
		BSR 	STATUS,5 		//0412 	1A83
		STR 	3CH 			//0413 	01BC
		BCR 	STATUS,5 		//0414 	1283
		LDR 	67H,0 			//0415 	0867
		BSR 	STATUS,5 		//0416 	1A83
		STR 	3BH 			//0417 	01BB

		//;main.C: 611: last_rf_code = rf_code;
		BCR 	STATUS,5 		//0418 	1283

		//;main.C: 612: last_rf_time = now;
		LCALL 	717H 			//0419 	3717
		RET		 					//041A 	0004
		DECRSZ 	3DH,0 		//041B 	0E3D
		LJUMP 	45BH 			//041C 	3C5B

		//;main.C: 615: if ((now - pairing_detect_start) >= 2000)
		BSR 	STATUS,5 		//041D 	1A83
		LDR 	3BH,0 			//041E 	083B
		BCR 	STATUS,5 		//041F 	1283
		SUBWR 	67H,0 			//0420 	0C67
		STR 	58H 			//0421 	01D8
		LDR 	68H,0 			//0422 	0868
		STR 	59H 			//0423 	01D9
		BSR 	STATUS,5 		//0424 	1A83
		LDR 	3CH,0 			//0425 	083C
		BTSS 	STATUS,0 		//0426 	1C03
		INCRSZ 	3CH,0 		//0427 	0A3C
		LJUMP 	42AH 			//0428 	3C2A
		LJUMP 	42CH 			//0429 	3C2C
		BCR 	STATUS,5 		//042A 	1283
		SUBWR 	59H,1 			//042B 	0CD9
		BCR 	STATUS,5 		//042C 	1283
		BCR 	STATUS,6 		//042D 	1303
		LDR 	69H,0 			//042E 	0869
		STR 	5AH 			//042F 	01DA
		BSR 	STATUS,5 		//0430 	1A83
		LDR 	3DH,0 			//0431 	083D
		BTSS 	STATUS,0 		//0432 	1C03
		INCRSZ 	3DH,0 		//0433 	0A3D
		LJUMP 	436H 			//0434 	3C36
		LJUMP 	438H 			//0435 	3C38
		BCR 	STATUS,5 		//0436 	1283
		SUBWR 	5AH,1 			//0437 	0CDA
		BCR 	STATUS,5 		//0438 	1283
		BCR 	STATUS,6 		//0439 	1303
		LDR 	6AH,0 			//043A 	086A
		STR 	5BH 			//043B 	01DB
		BSR 	STATUS,5 		//043C 	1A83
		LDR 	3EH,0 			//043D 	083E
		BTSS 	STATUS,0 		//043E 	1C03
		INCRSZ 	3EH,0 		//043F 	0A3E
		LJUMP 	442H 			//0440 	3C42
		LJUMP 	444H 			//0441 	3C44
		BCR 	STATUS,5 		//0442 	1283
		SUBWR 	5BH,1 			//0443 	0CDB
		BCR 	STATUS,5 		//0444 	1283
		BCR 	STATUS,6 		//0445 	1303
		LDR 	5BH,0 			//0446 	085B
		BTSS 	STATUS,2 		//0447 	1D03
		LJUMP 	454H 			//0448 	3C54
		LDR 	5AH,0 			//0449 	085A
		BTSS 	STATUS,2 		//044A 	1D03
		LJUMP 	454H 			//044B 	3C54
		LDWI 	7H 			//044C 	2A07
		SUBWR 	59H,0 			//044D 	0C59
		BTSS 	STATUS,2 		//044E 	1D03
		LJUMP 	452H 			//044F 	3C52
		LDWI 	D0H 			//0450 	2AD0
		SUBWR 	58H,0 			//0451 	0C58
		BTSS 	STATUS,0 		//0452 	1C03
		LJUMP 	458H 			//0453 	3C58

		//;main.C: 616: enter_pairing_mode();
		LCALL 	6F3H 			//0454 	36F3
		BCR 	PCLATH,5 		//0455 	128A
		BCR 	PCLATH,4 		//0456 	120A
		BCR 	PCLATH,3 		//0457 	118A

		//;main.C: 617: last_rf_code = rf_code;
		BCR 	STATUS,5 		//0458 	1283

		//;main.C: 618: last_rf_time = now;
		LCALL 	717H 			//0459 	3717
		RET		 					//045A 	0004
		LDWI 	2H 			//045B 	2A02
		XORWR 	3DH,0 			//045C 	043D
		LJUMP 	465H 			//045D 	3C65

		//;main.C: 622: }
		//;main.C: 623: } else {
		//;main.C: 624: if (pairing_state == 1) {
		DECRSZ 	3DH,0 		//045E 	0E3D
		LJUMP 	467H 			//045F 	3C67

		//;main.C: 626: pairing_state = 0;
		//;main.C: 627: pairing_detect_start = 0;
		//;main.C: 630: if (!is_paired) return;
		LCALL 	737H 			//0460 	3737
		BCR 	PCLATH,5 		//0461 	128A
		BCR 	PCLATH,4 		//0462 	120A
		BCR 	PCLATH,3 		//0463 	118A
		LDR 	3CH,0 			//0464 	083C
		BTSC 	STATUS,2 		//0465 	1503
		RET		 					//0466 	0004

		//;main.C: 632: }
		//;main.C: 633: }
		//;main.C: 636: if (pairing_state == 2) {
		LDWI 	2H 			//0467 	2A02
		XORWR 	3DH,0 			//0468 	043D
		BTSS 	STATUS,2 		//0469 	1D03
		LJUMP 	4D8H 			//046A 	3CD8

		//;main.C: 637: if ((now - pairing_mode_start) > 30000) {
		BSR 	STATUS,5 		//046B 	1A83
		LDR 	37H,0 			//046C 	0837
		BCR 	STATUS,5 		//046D 	1283
		SUBWR 	67H,0 			//046E 	0C67
		STR 	58H 			//046F 	01D8
		LDR 	68H,0 			//0470 	0868
		STR 	59H 			//0471 	01D9
		BSR 	STATUS,5 		//0472 	1A83
		LDR 	38H,0 			//0473 	0838
		BTSS 	STATUS,0 		//0474 	1C03
		INCRSZ 	38H,0 		//0475 	0A38
		LJUMP 	478H 			//0476 	3C78
		LJUMP 	47AH 			//0477 	3C7A
		BCR 	STATUS,5 		//0478 	1283
		SUBWR 	59H,1 			//0479 	0CD9
		BCR 	STATUS,5 		//047A 	1283
		BCR 	STATUS,6 		//047B 	1303
		LDR 	69H,0 			//047C 	0869
		STR 	5AH 			//047D 	01DA
		BSR 	STATUS,5 		//047E 	1A83
		LDR 	39H,0 			//047F 	0839
		BTSS 	STATUS,0 		//0480 	1C03
		INCRSZ 	39H,0 		//0481 	0A39
		LJUMP 	484H 			//0482 	3C84
		LJUMP 	486H 			//0483 	3C86
		BCR 	STATUS,5 		//0484 	1283
		SUBWR 	5AH,1 			//0485 	0CDA
		BCR 	STATUS,5 		//0486 	1283
		BCR 	STATUS,6 		//0487 	1303
		LDR 	6AH,0 			//0488 	086A
		STR 	5BH 			//0489 	01DB
		BSR 	STATUS,5 		//048A 	1A83
		LDR 	3AH,0 			//048B 	083A
		BTSS 	STATUS,0 		//048C 	1C03
		INCRSZ 	3AH,0 		//048D 	0A3A
		LJUMP 	490H 			//048E 	3C90
		LJUMP 	492H 			//048F 	3C92
		BCR 	STATUS,5 		//0490 	1283
		SUBWR 	5BH,1 			//0491 	0CDB
		BCR 	STATUS,5 		//0492 	1283
		BCR 	STATUS,6 		//0493 	1303
		LDR 	5BH,0 			//0494 	085B
		BTSS 	STATUS,2 		//0495 	1D03
		LJUMP 	4A2H 			//0496 	3CA2
		LDR 	5AH,0 			//0497 	085A
		BTSS 	STATUS,2 		//0498 	1D03
		LJUMP 	4A2H 			//0499 	3CA2
		LDWI 	75H 			//049A 	2A75
		SUBWR 	59H,0 			//049B 	0C59
		BTSS 	STATUS,2 		//049C 	1D03
		LJUMP 	4A0H 			//049D 	3CA0
		LDWI 	31H 			//049E 	2A31
		SUBWR 	58H,0 			//049F 	0C58
		BTSS 	STATUS,0 		//04A0 	1C03
		LJUMP 	4A8H 			//04A1 	3CA8

		//;main.C: 638: start_buzzer_seq(6);
		LDWI 	6H 			//04A2 	2A06
		LCALL 	6C0H 			//04A3 	36C0
		BCR 	PCLATH,5 		//04A4 	128A
		BCR 	PCLATH,4 		//04A5 	120A
		BCR 	PCLATH,3 		//04A6 	118A

		//;main.C: 639: exit_pairing_mode();
		LJUMP 	70FH 			//04A7 	3F0F

		//;main.C: 641: }
		//;main.C: 642: if (button == 0xC01 ||
		//;main.C: 643: button == 0xC04 ||
		//;main.C: 644: button == 0xC06 ||
		//;main.C: 645: button == 0xC09 ||
		//;main.C: 646: button == 0xC0D) {
		DECR 	61H,0 			//04A8 	0D61
		LDWI 	CH 			//04A9 	2A0C
		BTSC 	STATUS,2 		//04AA 	1503
		XORWR 	62H,0 			//04AB 	0462
		BTSC 	STATUS,2 		//04AC 	1503
		LJUMP 	4CAH 			//04AD 	3CCA
		LDWI 	4H 			//04AE 	2A04
		XORWR 	61H,0 			//04AF 	0461
		LDWI 	CH 			//04B0 	2A0C
		BTSC 	STATUS,2 		//04B1 	1503
		XORWR 	62H,0 			//04B2 	0462
		BTSC 	STATUS,2 		//04B3 	1503
		LJUMP 	4CAH 			//04B4 	3CCA
		LDWI 	6H 			//04B5 	2A06
		XORWR 	61H,0 			//04B6 	0461
		LDWI 	CH 			//04B7 	2A0C
		BTSC 	STATUS,2 		//04B8 	1503
		XORWR 	62H,0 			//04B9 	0462
		BTSC 	STATUS,2 		//04BA 	1503
		LJUMP 	4CAH 			//04BB 	3CCA
		LDWI 	9H 			//04BC 	2A09
		XORWR 	61H,0 			//04BD 	0461
		LDWI 	CH 			//04BE 	2A0C
		BTSC 	STATUS,2 		//04BF 	1503
		XORWR 	62H,0 			//04C0 	0462
		BTSC 	STATUS,2 		//04C1 	1503
		LJUMP 	4CAH 			//04C2 	3CCA
		LDWI 	DH 			//04C3 	2A0D
		XORWR 	61H,0 			//04C4 	0461
		LDWI 	CH 			//04C5 	2A0C
		BTSC 	STATUS,2 		//04C6 	1503
		XORWR 	62H,0 			//04C7 	0462
		BTSS 	STATUS,2 		//04C8 	1D03
		RET		 					//04C9 	0004

		//;main.C: 651: last_rf_code = rf_code;
		//;main.C: 652: last_rf_time = now;
		LCALL 	717H 			//04CA 	3717
		BCR 	PCLATH,5 		//04CB 	128A
		BCR 	PCLATH,4 		//04CC 	120A
		BCR 	PCLATH,3 		//04CD 	118A

		//;main.C: 653: pair_remote(remote_id);
		BCR 	STATUS,5 		//04CE 	1283
		LDR 	5FH,0 			//04CF 	085F
		STR 	57H 			//04D0 	01D7
		LDR 	5EH,0 			//04D1 	085E
		STR 	56H 			//04D2 	01D6
		LDR 	5DH,0 			//04D3 	085D
		STR 	55H 			//04D4 	01D5
		LDR 	5CH,0 			//04D5 	085C
		STR 	54H 			//04D6 	01D4
		LJUMP 	157H 			//04D7 	3957

		//;main.C: 656: }
		//;main.C: 660: if (!is_paired) return;
		LDR 	3CH,0 			//04D8 	083C
		BTSC 	STATUS,2 		//04D9 	1503
		RET		 					//04DA 	0004

		//;main.C: 661: if (remote_id != paired_remote_id) return;
		BSR 	STATUS,5 		//04DB 	1A83
		LDR 	36H,0 			//04DC 	0836
		BCR 	STATUS,5 		//04DD 	1283
		XORWR 	5FH,0 			//04DE 	045F
		BTSS 	STATUS,2 		//04DF 	1D03
		LJUMP 	4F1H 			//04E0 	3CF1
		BSR 	STATUS,5 		//04E1 	1A83
		LDR 	35H,0 			//04E2 	0835
		BCR 	STATUS,5 		//04E3 	1283
		XORWR 	5EH,0 			//04E4 	045E
		BTSS 	STATUS,2 		//04E5 	1D03
		LJUMP 	4F1H 			//04E6 	3CF1
		BSR 	STATUS,5 		//04E7 	1A83
		LDR 	34H,0 			//04E8 	0834
		BCR 	STATUS,5 		//04E9 	1283
		XORWR 	5DH,0 			//04EA 	045D
		BTSS 	STATUS,2 		//04EB 	1D03
		LJUMP 	4F1H 			//04EC 	3CF1
		BSR 	STATUS,5 		//04ED 	1A83
		LDR 	33H,0 			//04EE 	0833
		BCR 	STATUS,5 		//04EF 	1283
		XORWR 	5CH,0 			//04F0 	045C
		BTSS 	STATUS,2 		//04F1 	1D03
		RET		 					//04F2 	0004

		//;main.C: 664: if (rf_code == last_rf_code && (now - last_rf_time) < 200) return;
		BSR 	STATUS,5 		//04F3 	1A83
		LDR 	46H,0 			//04F4 	0846
		BCR 	STATUS,5 		//04F5 	1283
		XORWR 	66H,0 			//04F6 	0466
		BTSS 	STATUS,2 		//04F7 	1D03
		LJUMP 	509H 			//04F8 	3D09
		BSR 	STATUS,5 		//04F9 	1A83
		LDR 	45H,0 			//04FA 	0845
		BCR 	STATUS,5 		//04FB 	1283
		XORWR 	65H,0 			//04FC 	0465
		BTSS 	STATUS,2 		//04FD 	1D03
		LJUMP 	509H 			//04FE 	3D09
		BSR 	STATUS,5 		//04FF 	1A83
		LDR 	44H,0 			//0500 	0844
		BCR 	STATUS,5 		//0501 	1283
		XORWR 	64H,0 			//0502 	0464
		BTSS 	STATUS,2 		//0503 	1D03
		LJUMP 	509H 			//0504 	3D09
		BSR 	STATUS,5 		//0505 	1A83
		LDR 	43H,0 			//0506 	0843
		BCR 	STATUS,5 		//0507 	1283
		XORWR 	63H,0 			//0508 	0463
		BTSS 	STATUS,2 		//0509 	1D03
		LJUMP 	541H 			//050A 	3D41
		BSR 	STATUS,5 		//050B 	1A83
		LDR 	3FH,0 			//050C 	083F
		BCR 	STATUS,5 		//050D 	1283
		SUBWR 	67H,0 			//050E 	0C67
		STR 	58H 			//050F 	01D8
		LDR 	68H,0 			//0510 	0868
		STR 	59H 			//0511 	01D9
		BSR 	STATUS,5 		//0512 	1A83
		LDR 	40H,0 			//0513 	0840
		BTSS 	STATUS,0 		//0514 	1C03
		INCRSZ 	40H,0 		//0515 	0A40
		LJUMP 	518H 			//0516 	3D18
		LJUMP 	51AH 			//0517 	3D1A
		BCR 	STATUS,5 		//0518 	1283
		SUBWR 	59H,1 			//0519 	0CD9
		BCR 	STATUS,5 		//051A 	1283
		BCR 	STATUS,6 		//051B 	1303
		LDR 	69H,0 			//051C 	0869
		STR 	5AH 			//051D 	01DA
		BSR 	STATUS,5 		//051E 	1A83
		LDR 	41H,0 			//051F 	0841
		BTSS 	STATUS,0 		//0520 	1C03
		INCRSZ 	41H,0 		//0521 	0A41
		LJUMP 	524H 			//0522 	3D24
		LJUMP 	526H 			//0523 	3D26
		BCR 	STATUS,5 		//0524 	1283
		SUBWR 	5AH,1 			//0525 	0CDA
		BCR 	STATUS,5 		//0526 	1283
		BCR 	STATUS,6 		//0527 	1303
		LDR 	6AH,0 			//0528 	086A
		STR 	5BH 			//0529 	01DB
		BSR 	STATUS,5 		//052A 	1A83
		LDR 	42H,0 			//052B 	0842
		BTSS 	STATUS,0 		//052C 	1C03
		INCRSZ 	42H,0 		//052D 	0A42
		LJUMP 	530H 			//052E 	3D30
		LJUMP 	532H 			//052F 	3D32
		BCR 	STATUS,5 		//0530 	1283
		SUBWR 	5BH,1 			//0531 	0CDB
		BCR 	STATUS,5 		//0532 	1283
		BCR 	STATUS,6 		//0533 	1303
		LDR 	5BH,0 			//0534 	085B
		BTSS 	STATUS,2 		//0535 	1D03
		LJUMP 	541H 			//0536 	3D41
		LDR 	5AH,0 			//0537 	085A
		BTSS 	STATUS,2 		//0538 	1D03
		LJUMP 	541H 			//0539 	3D41
		LDR 	59H,0 			//053A 	0859
		BTSS 	STATUS,2 		//053B 	1D03
		LJUMP 	541H 			//053C 	3D41
		LDWI 	C8H 			//053D 	2AC8
		SUBWR 	58H,0 			//053E 	0C58
		BTSS 	STATUS,0 		//053F 	1C03
		RET		 					//0540 	0004

		//;main.C: 665: last_rf_code = rf_code;
		//;main.C: 666: last_rf_time = now;
		LCALL 	717H 			//0541 	3717
		BCR 	PCLATH,5 		//0542 	128A
		BCR 	PCLATH,4 		//0543 	120A
		BCR 	PCLATH,3 		//0544 	118A

		//;main.C: 669: unsigned char changed = 0;
		BCR 	STATUS,5 		//0545 	1283
		CLRR 	60H 			//0546 	0160

		//;main.C: 671: switch (button) {
		LJUMP 	57FH 			//0547 	3D7F

		//;main.C: 679: rf_running = !actual_running;
		LDR 	48H,0 			//0548 	0848
		BTSS 	STATUS,2 		//0549 	1D03
		LJUMP 	54DH 			//054A 	3D4D
		LDWI 	1H 			//054B 	2A01
		LJUMP 	54EH 			//054C 	3D4E
		LDWI 	0H 			//054D 	2A00
		STR 	45H 			//054E 	01C5

		//;main.C: 680: if (!rf_running) {
		LDR 	45H,0 			//054F 	0845
		BTSS 	STATUS,2 		//0550 	1D03
		LJUMP 	554H 			//0551 	3D54

		//;main.C: 681: rf_relay1 = 0;
		CLRR 	44H 			//0552 	0144

		//;main.C: 682: rf_relay2 = 0;
		CLRR 	43H 			//0553 	0143

		//;main.C: 683: }
		//;main.C: 684: changed = 1;
		CLRR 	60H 			//0554 	0160
		INCR	60H,1 			//0555 	09E0

		//;main.C: 685: break;
		LJUMP 	595H 			//0556 	3D95

		//;main.C: 689: if (actual_running && rf_speed > 1) {
		LDR 	48H,0 			//0557 	0848
		BTSC 	STATUS,2 		//0558 	1503
		LJUMP 	595H 			//0559 	3D95
		LDWI 	2H 			//055A 	2A02
		SUBWR 	6DH,0 			//055B 	0C6D
		BTSS 	STATUS,0 		//055C 	1C03
		LJUMP 	595H 			//055D 	3D95

		//;main.C: 690: rf_speed--;
		DECR 	6DH,1 			//055E 	0DED
		LJUMP 	554H 			//055F 	3D54

		//;main.C: 697: if (actual_running && rf_speed < 3) {
		LDR 	48H,0 			//0560 	0848
		BTSC 	STATUS,2 		//0561 	1503
		LJUMP 	595H 			//0562 	3D95
		LDWI 	3H 			//0563 	2A03
		SUBWR 	6DH,0 			//0564 	0C6D
		BTSC 	STATUS,0 		//0565 	1403
		LJUMP 	595H 			//0566 	3D95

		//;main.C: 698: rf_speed++;
		INCR	6DH,1 			//0567 	09ED
		LJUMP 	554H 			//0568 	3D54

		//;main.C: 705: if (actual_running) {
		LDR 	48H,0 			//0569 	0848
		BTSC 	STATUS,2 		//056A 	1503
		LJUMP 	595H 			//056B 	3D95

		//;main.C: 706: rf_relay1 = !rf_relay1;
		LDR 	44H,0 			//056C 	0844
		BTSS 	STATUS,2 		//056D 	1D03
		LJUMP 	571H 			//056E 	3D71
		LDWI 	1H 			//056F 	2A01
		LJUMP 	572H 			//0570 	3D72
		LDWI 	0H 			//0571 	2A00
		STR 	44H 			//0572 	01C4
		LJUMP 	554H 			//0573 	3D54

		//;main.C: 713: if (actual_running) {
		LDR 	48H,0 			//0574 	0848
		BTSC 	STATUS,2 		//0575 	1503
		LJUMP 	595H 			//0576 	3D95

		//;main.C: 714: rf_relay2 = !rf_relay2;
		LDR 	43H,0 			//0577 	0843
		BTSS 	STATUS,2 		//0578 	1D03
		LJUMP 	57CH 			//0579 	3D7C
		LDWI 	1H 			//057A 	2A01
		LJUMP 	57DH 			//057B 	3D7D
		LDWI 	0H 			//057C 	2A00
		STR 	43H 			//057D 	01C3
		LJUMP 	554H 			//057E 	3D54
		LDR 	62H,0 			//057F 	0862
		XORWI 	CH 			//0580 	260C
		BTSC 	STATUS,2 		//0581 	1503
		LJUMP 	584H 			//0582 	3D84
		LJUMP 	5A0H 			//0583 	3DA0
		LDR 	61H,0 			//0584 	0861
		XORWI 	1H 			//0585 	2601
		BTSC 	STATUS,2 		//0586 	1503
		LJUMP 	548H 			//0587 	3D48
		XORWI 	5H 			//0588 	2605
		BTSC 	STATUS,2 		//0589 	1503
		LJUMP 	569H 			//058A 	3D69
		XORWI 	2H 			//058B 	2602
		BTSC 	STATUS,2 		//058C 	1503
		LJUMP 	574H 			//058D 	3D74
		XORWI 	FH 			//058E 	260F
		BTSC 	STATUS,2 		//058F 	1503
		LJUMP 	557H 			//0590 	3D57
		XORWI 	4H 			//0591 	2604
		BTSC 	STATUS,2 		//0592 	1503
		LJUMP 	560H 			//0593 	3D60
		LJUMP 	5A0H 			//0594 	3DA0

		//;main.C: 723: if (!changed) return;
		LDR 	60H,0 			//0595 	0860
		BTSC 	STATUS,2 		//0596 	1503
		RET		 					//0597 	0004

		//;main.C: 725: rf_dirty = 1;
		CLRR 	42H 			//0598 	0142
		INCR	42H,1 			//0599 	09C2

		//;main.C: 728: seed_knob_shadow();
		LCALL 	6E2H 			//059A 	36E2
		BCR 	PCLATH,5 		//059B 	128A
		BCR 	PCLATH,4 		//059C 	120A
		BCR 	PCLATH,3 		//059D 	118A

		//;main.C: 730: apply_motor_command(1);
		LDWI 	1H 			//059E 	2A01
		LCALL 	5FBH 			//059F 	35FB
		RET		 					//05A0 	0004

		//;main.C: 822: if (!uart1_data_ready) return;
		BCR 	STATUS,5 		//05A1 	1283
		LDR 	4AH,0 			//05A2 	084A
		BTSC 	STATUS,2 		//05A3 	1503
		RET		 					//05A4 	0004

		//;main.C: 824: unsigned char cmd = uart1_last_byte;
		LDR 	49H,0 			//05A5 	0849
		STR 	55H 			//05A6 	01D5

		//;main.C: 825: uart1_data_ready = 0;
		CLRR 	4AH 			//05A7 	014A

		//;main.C: 888: break;
		//;main.C: 827: switch (cmd) {
		XORWI 	4DH 			//05A8 	264D
		BTSC 	STATUS,2 		//05A9 	1503
		LJUMP 	5ECH 			//05AA 	3DEC
		XORWI 	2H 			//05AB 	2602
		BTSC 	STATUS,2 		//05AC 	1503
		LJUMP 	5D9H 			//05AD 	3DD9
		XORWI 	2EH 			//05AE 	262E
		BTSC 	STATUS,2 		//05AF 	1503
		LJUMP 	5BBH 			//05B0 	3DBB
		XORWI 	3H 			//05B1 	2603
		BTSC 	STATUS,2 		//05B2 	1503
		LJUMP 	5C4H 			//05B3 	3DC4
		XORWI 	1H 			//05B4 	2601
		BTSC 	STATUS,2 		//05B5 	1503
		LJUMP 	5CAH 			//05B6 	3DCA
		XORWI 	7H 			//05B7 	2607
		BTSC 	STATUS,2 		//05B8 	1503
		LJUMP 	5D3H 			//05B9 	3DD3
		LJUMP 	5FAH 			//05BA 	3DFA

		//;main.C: 829: case 0x61:
		//;main.C: 830: PORTC |= (1 << 2); relay1_state = 1;
		BSR 	7H,2 			//05BB 	1907
		LDWI 	3H 			//05BC 	2A03

		//;main.C: 831: actual_relay1 = 1;
		CLRR 	47H 			//05BD 	0147
		INCR	47H,1 			//05BE 	09C7

		//;main.C: 832: rf_relay1 = 1;
		CLRR 	44H 			//05BF 	0144
		INCR	44H,1 			//05C0 	09C4

		//;main.C: 833: knob_relay1 = 1;
		CLRR 	40H 			//05C1 	0140
		INCR	40H,1 			//05C2 	09C0

		//;main.C: 834: start_buzzer_seq(3);
		LJUMP 	6C0H 			//05C3 	3EC0

		//;main.C: 837: case 0x62:
		//;main.C: 835: break;
		//;main.C: 838: PORTC &= ~(1 << 2); relay1_state = 0;
		BCR 	7H,2 			//05C4 	1107
		LDWI 	3H 			//05C5 	2A03

		//;main.C: 839: actual_relay1 = 0;
		CLRR 	47H 			//05C6 	0147

		//;main.C: 840: rf_relay1 = 0;
		CLRR 	44H 			//05C7 	0144

		//;main.C: 841: knob_relay1 = 0;
		CLRR 	40H 			//05C8 	0140

		//;main.C: 842: start_buzzer_seq(3);
		LJUMP 	6C0H 			//05C9 	3EC0

		//;main.C: 845: case 0x63:
		//;main.C: 843: break;
		//;main.C: 846: PORTA |= (1 << 7); relay2_state = 1;
		BSR 	5H,7 			//05CA 	1B85
		LDWI 	3H 			//05CB 	2A03

		//;main.C: 847: actual_relay2 = 1;
		CLRR 	46H 			//05CC 	0146
		INCR	46H,1 			//05CD 	09C6

		//;main.C: 848: rf_relay2 = 1;
		CLRR 	43H 			//05CE 	0143
		INCR	43H,1 			//05CF 	09C3

		//;main.C: 849: knob_relay2 = 1;
		CLRR 	3FH 			//05D0 	013F
		INCR	3FH,1 			//05D1 	09BF

		//;main.C: 850: start_buzzer_seq(3);
		LJUMP 	6C0H 			//05D2 	3EC0

		//;main.C: 853: case 0x64:
		//;main.C: 851: break;
		//;main.C: 854: PORTA &= ~(1 << 7); relay2_state = 0;
		BCR 	5H,7 			//05D3 	1385
		LDWI 	3H 			//05D4 	2A03

		//;main.C: 855: actual_relay2 = 0;
		CLRR 	46H 			//05D5 	0146

		//;main.C: 856: rf_relay2 = 0;
		CLRR 	43H 			//05D6 	0143

		//;main.C: 857: knob_relay2 = 0;
		CLRR 	3FH 			//05D7 	013F

		//;main.C: 858: start_buzzer_seq(3);
		LJUMP 	6C0H 			//05D8 	3EC0

		//;main.C: 861: case 0x4F:
		//;main.C: 859: break;
		//;main.C: 863: PORTC &= ~(1 << 2); PORTA &= ~(1 << 7);
		BCR 	7H,2 			//05D9 	1107

		//;main.C: 865: relay2_state = 0;
		BCR 	5H,7 			//05DA 	1385

		//;main.C: 866: actual_relay1 = 0; actual_relay2 = 0;
		CLRR 	47H 			//05DB 	0147
		CLRR 	46H 			//05DC 	0146

		//;main.C: 867: rf_relay1 = 0; rf_relay2 = 0;
		CLRR 	44H 			//05DD 	0144
		CLRR 	43H 			//05DE 	0143

		//;main.C: 868: knob_relay1 = 0; knob_relay2 = 0;
		CLRR 	40H 			//05DF 	0140

		//;main.C: 869: start_stop_state = 0;
		CLRR 	3FH 			//05E0 	013F

		//;main.C: 870: actual_running = 0;
		CLRR 	48H 			//05E1 	0148

		//;main.C: 871: rf_running = 0;
		CLRR 	45H 			//05E2 	0145

		//;main.C: 872: knob_running = 0;
		CLRR 	41H 			//05E3 	0141

		//;main.C: 873: rf_dirty = 0;
		CLRR 	42H 			//05E4 	0142

		//;main.C: 874: knob_dirty = 0;
		CLRR 	3EH 			//05E5 	013E

		//;main.C: 875: seed_knob_shadow();
		LCALL 	6E2H 			//05E6 	36E2
		BCR 	PCLATH,5 		//05E7 	128A
		BCR 	PCLATH,4 		//05E8 	120A
		BCR 	PCLATH,3 		//05E9 	118A

		//;main.C: 876: start_buzzer_seq(2);
		LDWI 	2H 			//05EA 	2A02
		LJUMP 	6C0H 			//05EB 	3EC0

		//;main.C: 880: start_stop_state = 1;
		//;main.C: 877: break;
		//;main.C: 881: actual_running = 1;
		CLRR 	48H 			//05EC 	0148
		INCR	48H,1 			//05ED 	09C8

		//;main.C: 882: rf_running = 1;
		CLRR 	45H 			//05EE 	0145
		INCR	45H,1 			//05EF 	09C5

		//;main.C: 883: knob_running = 1;
		CLRR 	41H 			//05F0 	0141
		INCR	41H,1 			//05F1 	09C1

		//;main.C: 884: rf_dirty = 0;
		CLRR 	42H 			//05F2 	0142

		//;main.C: 885: knob_dirty = 0;
		CLRR 	3EH 			//05F3 	013E

		//;main.C: 886: seed_knob_shadow();
		LCALL 	6E2H 			//05F4 	36E2
		BCR 	PCLATH,5 		//05F5 	128A
		BCR 	PCLATH,4 		//05F6 	120A
		BCR 	PCLATH,3 		//05F7 	118A

		//;main.C: 887: start_buzzer_seq(1);
		LDWI 	1H 			//05F8 	2A01
		LJUMP 	6C0H 			//05F9 	3EC0
		RET		 					//05FA 	0004
		STR 	52H 			//05FB 	01D2

		//;main.C: 450: unsigned char p_running, p_speed, p_relay1, p_relay2;
		//;main.C: 452: if (from_rf) {
		LDR 	52H,0 			//05FC 	0852
		BTSC 	STATUS,2 		//05FD 	1503
		LJUMP 	60BH 			//05FE 	3E0B

		//;main.C: 453: if (!rf_dirty) return;
		LDR 	42H,0 			//05FF 	0842
		BTSC 	STATUS,2 		//0600 	1503
		RET		 					//0601 	0004

		//;main.C: 454: rf_dirty = 0;
		CLRR 	42H 			//0602 	0142

		//;main.C: 455: p_running = rf_running;
		LDR 	45H,0 			//0603 	0845
		STR 	53H 			//0604 	01D3

		//;main.C: 456: p_speed = rf_speed;
		LDR 	6DH,0 			//0605 	086D
		STR 	55H 			//0606 	01D5

		//;main.C: 457: p_relay1 = rf_relay1;
		LDR 	44H,0 			//0607 	0844
		STR 	56H 			//0608 	01D6

		//;main.C: 458: p_relay2 = rf_relay2;
		LDR 	43H,0 			//0609 	0843
		LJUMP 	616H 			//060A 	3E16

		//;main.C: 459: } else {
		//;main.C: 460: if (!knob_dirty) return;
		LDR 	3EH,0 			//060B 	083E
		BTSC 	STATUS,2 		//060C 	1503
		RET		 					//060D 	0004

		//;main.C: 461: knob_dirty = 0;
		CLRR 	3EH 			//060E 	013E

		//;main.C: 462: p_running = knob_running;
		LDR 	41H,0 			//060F 	0841
		STR 	53H 			//0610 	01D3

		//;main.C: 463: p_speed = knob_speed;
		LDR 	6CH,0 			//0611 	086C
		STR 	55H 			//0612 	01D5

		//;main.C: 464: p_relay1 = knob_relay1;
		LDR 	40H,0 			//0613 	0840
		STR 	56H 			//0614 	01D6

		//;main.C: 465: p_relay2 = knob_relay2;
		LDR 	3FH,0 			//0615 	083F
		STR 	57H 			//0616 	01D7

		//;main.C: 466: }
		//;main.C: 469: if (p_running != actual_running) {
		LDR 	53H,0 			//0617 	0853
		XORWR 	48H,0 			//0618 	0448
		BTSC 	STATUS,2 		//0619 	1503
		LJUMP 	63CH 			//061A 	3E3C

		//;main.C: 474: start_stop_state = 0;
		LDR 	53H,0 			//061B 	0853
		BTSS 	STATUS,2 		//061C 	1D03
		LJUMP 	62CH 			//061D 	3E2C

		//;main.C: 475: UART_Transmit(1, 0x4F);
		LDWI 	4FH 			//061E 	2A4F
		STR 	4DH 			//061F 	01CD
		LDWI 	1H 			//0620 	2A01
		LCALL 	6A6H 			//0621 	36A6
		BCR 	PCLATH,5 		//0622 	128A
		BCR 	PCLATH,4 		//0623 	120A
		BCR 	PCLATH,3 		//0624 	118A

		//;main.C: 476: actual_running = 0;
		BCR 	STATUS,5 		//0625 	1283
		BCR 	STATUS,6 		//0626 	1303
		LDWI 	2H 			//0627 	2A02
		CLRR 	48H 			//0628 	0148

		//;main.C: 477: p_relay1 = 0;
		CLRR 	56H 			//0629 	0156

		//;main.C: 478: p_relay2 = 0;
		CLRR 	57H 			//062A 	0157

		//;main.C: 479: start_buzzer_seq(2);
		LJUMP 	638H 			//062B 	3E38

		//;main.C: 480: } else {
		//;main.C: 483: UART_Transmit(1, 0x4D);
		LDWI 	4DH 			//062C 	2A4D
		STR 	4DH 			//062D 	01CD
		LDWI 	1H 			//062E 	2A01
		LCALL 	6A6H 			//062F 	36A6
		BCR 	PCLATH,5 		//0630 	128A
		BCR 	PCLATH,4 		//0631 	120A
		BCR 	PCLATH,3 		//0632 	118A

		//;main.C: 484: actual_running = 1;
		BCR 	STATUS,5 		//0633 	1283
		BCR 	STATUS,6 		//0634 	1303
		LDWI 	1H 			//0635 	2A01
		CLRR 	48H 			//0636 	0148
		INCR	48H,1 			//0637 	09C8

		//;main.C: 485: start_buzzer_seq(1);
		LCALL 	6C0H 			//0638 	36C0
		BCR 	PCLATH,5 		//0639 	128A
		BCR 	PCLATH,4 		//063A 	120A
		BCR 	PCLATH,3 		//063B 	118A

		//;main.C: 486: }
		//;main.C: 487: }
		//;main.C: 490: if (actual_running && (p_speed != actual_speed)) {
		BCR 	STATUS,5 		//063C 	1283
		LDR 	48H,0 			//063D 	0848
		BTSC 	STATUS,2 		//063E 	1503
		LJUMP 	66BH 			//063F 	3E6B
		LDR 	55H,0 			//0640 	0855
		XORWR 	6EH,0 			//0641 	046E
		BTSC 	STATUS,2 		//0642 	1503
		LJUMP 	66BH 			//0643 	3E6B

		//;main.C: 491: unsigned char cmd = 0;
		CLRR 	54H 			//0644 	0154

		//;main.C: 492: switch (p_speed) {
		LJUMP 	64DH 			//0645 	3E4D
		LDWI 	31H 			//0646 	2A31
		LJUMP 	64BH 			//0647 	3E4B
		LDWI 	32H 			//0648 	2A32
		LJUMP 	64BH 			//0649 	3E4B
		LDWI 	33H 			//064A 	2A33
		STR 	54H 			//064B 	01D4
		LJUMP 	658H 			//064C 	3E58
		LDR 	55H,0 			//064D 	0855
		XORWI 	1H 			//064E 	2601
		BTSC 	STATUS,2 		//064F 	1503
		LJUMP 	646H 			//0650 	3E46
		XORWI 	3H 			//0651 	2603
		BTSC 	STATUS,2 		//0652 	1503
		LJUMP 	648H 			//0653 	3E48
		XORWI 	1H 			//0654 	2601
		BTSC 	STATUS,2 		//0655 	1503
		LJUMP 	64AH 			//0656 	3E4A
		LJUMP 	658H 			//0657 	3E58

		//;main.C: 498: if (cmd) {
		LDR 	54H,0 			//0658 	0854
		BTSC 	STATUS,2 		//0659 	1503
		LJUMP 	66BH 			//065A 	3E6B

		//;main.C: 499: UART_Transmit(1, cmd);
		LDR 	54H,0 			//065B 	0854
		STR 	4DH 			//065C 	01CD
		LDWI 	1H 			//065D 	2A01
		LCALL 	6A6H 			//065E 	36A6
		BCR 	PCLATH,5 		//065F 	128A
		BCR 	PCLATH,4 		//0660 	120A
		BCR 	PCLATH,3 		//0661 	118A

		//;main.C: 500: actual_speed = p_speed;
		BCR 	STATUS,5 		//0662 	1283
		BCR 	STATUS,6 		//0663 	1303
		LDR 	55H,0 			//0664 	0855
		STR 	6EH 			//0665 	01EE

		//;main.C: 501: start_buzzer_seq(3);
		LDWI 	3H 			//0666 	2A03
		LCALL 	6C0H 			//0667 	36C0
		BCR 	PCLATH,5 		//0668 	128A
		BCR 	PCLATH,4 		//0669 	120A
		BCR 	PCLATH,3 		//066A 	118A

		//;main.C: 502: }
		//;main.C: 503: }
		//;main.C: 506: if (p_relay1 != actual_relay1) {
		BCR 	STATUS,5 		//066B 	1283
		LDR 	56H,0 			//066C 	0856
		XORWR 	47H,0 			//066D 	0447
		BTSC 	STATUS,2 		//066E 	1503
		LJUMP 	68AH 			//066F 	3E8A

		//;main.C: 507: if (p_relay1) { PORTC |= (1 << 2); relay1_state = 1; UART_Transmit(1, 0x61
		//+                          ); }
		LDR 	56H,0 			//0670 	0856
		BTSC 	STATUS,2 		//0671 	1503
		LJUMP 	676H 			//0672 	3E76
		BSR 	7H,2 			//0673 	1907
		LDWI 	61H 			//0674 	2A61
		LJUMP 	678H 			//0675 	3E78

		//;main.C: 508: else { PORTC &= ~(1 << 2); relay1_state = 0; UART_Transmit(1, 0x62); }
		BCR 	7H,2 			//0676 	1107
		LDWI 	62H 			//0677 	2A62
		STR 	4DH 			//0678 	01CD
		LDWI 	1H 			//0679 	2A01
		LCALL 	6A6H 			//067A 	36A6
		BCR 	PCLATH,5 		//067B 	128A
		BCR 	PCLATH,4 		//067C 	120A
		BCR 	PCLATH,3 		//067D 	118A

		//;main.C: 509: actual_relay1 = p_relay1;
		BCR 	STATUS,5 		//067E 	1283
		BCR 	STATUS,6 		//067F 	1303
		LDR 	56H,0 			//0680 	0856
		STR 	47H 			//0681 	01C7

		//;main.C: 513: if (actual_running) start_buzzer_seq(3);
		LDR 	48H,0 			//0682 	0848
		BTSC 	STATUS,2 		//0683 	1503
		LJUMP 	68AH 			//0684 	3E8A
		LDWI 	3H 			//0685 	2A03
		LCALL 	6C0H 			//0686 	36C0
		BCR 	PCLATH,5 		//0687 	128A
		BCR 	PCLATH,4 		//0688 	120A
		BCR 	PCLATH,3 		//0689 	118A

		//;main.C: 514: }
		//;main.C: 517: if (p_relay2 != actual_relay2) {
		BCR 	STATUS,5 		//068A 	1283
		LDR 	57H,0 			//068B 	0857
		XORWR 	46H,0 			//068C 	0446
		BTSC 	STATUS,2 		//068D 	1503
		RET		 					//068E 	0004

		//;main.C: 518: if (p_relay2) { PORTA |= (1 << 7); relay2_state = 1; UART_Transmit(1, 0x63
		//+                          ); }
		LDR 	57H,0 			//068F 	0857
		BTSC 	STATUS,2 		//0690 	1503
		LJUMP 	695H 			//0691 	3E95
		BSR 	5H,7 			//0692 	1B85
		LDWI 	63H 			//0693 	2A63
		LJUMP 	697H 			//0694 	3E97

		//;main.C: 519: else { PORTA &= ~(1 << 7); relay2_state = 0; UART_Transmit(1, 0x64); }
		BCR 	5H,7 			//0695 	1385
		LDWI 	64H 			//0696 	2A64
		STR 	4DH 			//0697 	01CD
		LDWI 	1H 			//0698 	2A01
		LCALL 	6A6H 			//0699 	36A6
		BCR 	PCLATH,5 		//069A 	128A
		BCR 	PCLATH,4 		//069B 	120A
		BCR 	PCLATH,3 		//069C 	118A

		//;main.C: 520: actual_relay2 = p_relay2;
		BCR 	STATUS,5 		//069D 	1283
		BCR 	STATUS,6 		//069E 	1303
		LDR 	57H,0 			//069F 	0857
		STR 	46H 			//06A0 	01C6

		//;main.C: 523: if (actual_running) start_buzzer_seq(3);
		LDR 	48H,0 			//06A1 	0848
		BTSC 	STATUS,2 		//06A2 	1503
		RET		 					//06A3 	0004
		LDWI 	3H 			//06A4 	2A03
		LJUMP 	6C0H 			//06A5 	3EC0
		STR 	4EH 			//06A6 	01CE

		//;comm.c: 129: if (uart == 0) {
		LDR 	4EH,0 			//06A7 	084E
		BTSS 	STATUS,2 		//06A8 	1D03
		LJUMP 	6B5H 			//06A9 	3EB5
		BSR 	STATUS,5 		//06AA 	1A83
		BSR 	STATUS,6 		//06AB 	1B03
		BTSS 	1FH,0 			//06AC 	1C1F
		LJUMP 	6AAH 			//06AD 	3EAA

		//;comm.c: 131: UR0DATL = data;
		BCR 	STATUS,5 		//06AE 	1283
		BCR 	STATUS,6 		//06AF 	1303
		LDR 	4DH,0 			//06B0 	084D
		BSR 	STATUS,5 		//06B1 	1A83
		BSR 	STATUS,6 		//06B2 	1B03
		STR 	5H 			//06B3 	0185

		//;comm.c: 132: }
		RET		 					//06B4 	0004

		//;comm.c: 133: else if (uart == 1) {
		DECR 	4EH,0 			//06B5 	0D4E
		BTSS 	STATUS,2 		//06B6 	1D03
		RET		 					//06B7 	0004
		BSR 	STATUS,5 		//06B8 	1A83
		BTSS 	15H,0 			//06B9 	1C15
		LJUMP 	6B8H 			//06BA 	3EB8

		//;comm.c: 135: UR1DATL = data;
		BCR 	STATUS,5 		//06BB 	1283
		LDR 	4DH,0 			//06BC 	084D
		BSR 	STATUS,5 		//06BD 	1A83
		STR 	10H 			//06BE 	0190
		RET		 					//06BF 	0004
		BCR 	STATUS,5 		//06C0 	1283
		BCR 	STATUS,6 		//06C1 	1303
		STR 	51H 			//06C2 	01D1

		//;main.C: 321: buzzer_enable();
		BSR 	STATUS,5 		//06C3 	1A83
		BSR 	1EH,7 			//06C4 	1B9E

		//;main.C: 322: buzzer_state = type;
		BCR 	STATUS,5 		//06C5 	1283
		LDR 	51H,0 			//06C6 	0851
		STR 	3BH 			//06C7 	01BB

		//;main.C: 323: buzzer_step = 0;
		CLRR 	3AH 			//06C8 	013A

		//;main.C: 324: buzzer_step_start = millis_fast();
		BCR 	STATUS,5 		//06C9 	1283
		LDR 	23H,0 			//06CA 	0823
		STR 	50H 			//06CB 	01D0
		LDR 	22H,0 			//06CC 	0822
		STR 	4FH 			//06CD 	01CF
		LDR 	21H,0 			//06CE 	0821
		STR 	4EH 			//06CF 	01CE
		LDR 	20H,0 			//06D0 	0820
		STR 	4DH 			//06D1 	01CD
		LDR 	50H,0 			//06D2 	0850
		BSR 	STATUS,5 		//06D3 	1A83
		STR 	32H 			//06D4 	01B2
		BCR 	STATUS,5 		//06D5 	1283
		LDR 	4FH,0 			//06D6 	084F
		BSR 	STATUS,5 		//06D7 	1A83
		STR 	31H 			//06D8 	01B1
		BCR 	STATUS,5 		//06D9 	1283
		LDR 	4EH,0 			//06DA 	084E
		BSR 	STATUS,5 		//06DB 	1A83
		STR 	30H 			//06DC 	01B0
		BCR 	STATUS,5 		//06DD 	1283
		LDR 	4DH,0 			//06DE 	084D
		BSR 	STATUS,5 		//06DF 	1A83
		STR 	2FH 			//06E0 	01AF
		RET		 					//06E1 	0004

		//;main.C: 421: unsigned char s, r;
		//;main.C: 422: read_current_pin_state(&s, &r);
		LDWI 	53H 			//06E2 	2A53
		STR 	4DH 			//06E3 	01CD
		LDWI 	54H 			//06E4 	2A54
		LCALL 	770H 			//06E5 	3770
		BCR 	PCLATH,5 		//06E6 	128A
		BCR 	PCLATH,4 		//06E7 	120A
		BCR 	PCLATH,3 		//06E8 	118A

		//;main.C: 423: if (s != 0xFF) {
		INCR	54H,0 			//06E9 	0954
		BTSC 	STATUS,2 		//06EA 	1503
		LJUMP 	6F0H 			//06EB 	3EF0

		//;main.C: 424: last_pin_speed = s;
		LDR 	54H,0 			//06EC 	0854
		STR 	39H 			//06ED 	01B9

		//;main.C: 425: last_pin_running = r;
		LDR 	53H,0 			//06EE 	0853
		STR 	38H 			//06EF 	01B8

		//;main.C: 426: }
		//;main.C: 427: knob_override_active = 1;
		CLRR 	37H 			//06F0 	0137
		INCR	37H,1 			//06F1 	09B7
		RET		 					//06F2 	0004

		//;main.C: 531: pairing_state = 2;
		LDWI 	2H 			//06F3 	2A02
		STR 	3DH 			//06F4 	01BD

		//;main.C: 532: pairing_mode_start = millis_fast();
		BCR 	STATUS,5 		//06F5 	1283
		LDR 	23H,0 			//06F6 	0823
		STR 	50H 			//06F7 	01D0
		LDR 	22H,0 			//06F8 	0822
		STR 	4FH 			//06F9 	01CF
		LDR 	21H,0 			//06FA 	0821
		STR 	4EH 			//06FB 	01CE
		LDR 	20H,0 			//06FC 	0820
		STR 	4DH 			//06FD 	01CD
		LDR 	50H,0 			//06FE 	0850
		BSR 	STATUS,5 		//06FF 	1A83
		STR 	3AH 			//0700 	01BA
		BCR 	STATUS,5 		//0701 	1283
		LDR 	4FH,0 			//0702 	084F
		BSR 	STATUS,5 		//0703 	1A83
		STR 	39H 			//0704 	01B9
		BCR 	STATUS,5 		//0705 	1283
		LDR 	4EH,0 			//0706 	084E
		BSR 	STATUS,5 		//0707 	1A83
		STR 	38H 			//0708 	01B8
		BCR 	STATUS,5 		//0709 	1283
		LDR 	4DH,0 			//070A 	084D
		BSR 	STATUS,5 		//070B 	1A83
		STR 	37H 			//070C 	01B7

		//;main.C: 533: start_buzzer_seq(4);
		LDWI 	4H 			//070D 	2A04
		LJUMP 	6C0H 			//070E 	3EC0

		//;main.C: 537: pairing_state = 0;
		BCR 	STATUS,5 		//070F 	1283
		CLRR 	3DH 			//0710 	013D

		//;main.C: 538: pairing_detect_start = 0;
		BSR 	STATUS,5 		//0711 	1A83
		CLRR 	3BH 			//0712 	013B
		CLRR 	3CH 			//0713 	013C
		CLRR 	3DH 			//0714 	013D
		CLRR 	3EH 			//0715 	013E
		RET		 					//0716 	0004
		LDR 	66H,0 			//0717 	0866
		BSR 	STATUS,5 		//0718 	1A83
		STR 	46H 			//0719 	01C6
		BCR 	STATUS,5 		//071A 	1283
		LDR 	65H,0 			//071B 	0865
		BSR 	STATUS,5 		//071C 	1A83
		STR 	45H 			//071D 	01C5
		BCR 	STATUS,5 		//071E 	1283
		LDR 	64H,0 			//071F 	0864
		BSR 	STATUS,5 		//0720 	1A83
		STR 	44H 			//0721 	01C4
		BCR 	STATUS,5 		//0722 	1283
		LDR 	63H,0 			//0723 	0863
		BSR 	STATUS,5 		//0724 	1A83
		STR 	43H 			//0725 	01C3
		BCR 	STATUS,5 		//0726 	1283
		LDR 	6AH,0 			//0727 	086A
		BSR 	STATUS,5 		//0728 	1A83
		STR 	42H 			//0729 	01C2
		BCR 	STATUS,5 		//072A 	1283
		LDR 	69H,0 			//072B 	0869
		BSR 	STATUS,5 		//072C 	1A83
		STR 	41H 			//072D 	01C1
		BCR 	STATUS,5 		//072E 	1283
		LDR 	68H,0 			//072F 	0868
		BSR 	STATUS,5 		//0730 	1A83
		STR 	40H 			//0731 	01C0
		BCR 	STATUS,5 		//0732 	1283
		LDR 	67H,0 			//0733 	0867
		BSR 	STATUS,5 		//0734 	1A83
		STR 	3FH 			//0735 	01BF
		RET		 					//0736 	0004
		CLRR 	3DH 			//0737 	013D
		BSR 	STATUS,5 		//0738 	1A83
		CLRR 	3BH 			//0739 	013B
		CLRR 	3CH 			//073A 	013C
		CLRR 	3DH 			//073B 	013D
		CLRR 	3EH 			//073C 	013E
		BCR 	STATUS,5 		//073D 	1283
		RET		 					//073E 	0004

		//;main.C: 760: unsigned char pin_speed, pin_running;
		//;main.C: 762: read_current_pin_state(&pin_speed, &pin_running);
		LDWI 	58H 			//073F 	2A58
		STR 	4DH 			//0740 	01CD
		LDWI 	59H 			//0741 	2A59
		LCALL 	770H 			//0742 	3770
		BCR 	PCLATH,5 		//0743 	128A
		BCR 	PCLATH,4 		//0744 	120A
		BCR 	PCLATH,3 		//0745 	118A

		//;main.C: 766: if (pin_speed == 0xFF) return;
		INCRSZ 	59H,0 		//0746 	0A59
		LJUMP 	749H 			//0747 	3F49
		RET		 					//0748 	0004

		//;main.C: 771: if (pin_speed == last_pin_speed &&
		//;main.C: 772: pin_running == last_pin_running) {
		LDR 	59H,0 			//0749 	0859
		XORWR 	39H,0 			//074A 	0439
		BTSS 	STATUS,2 		//074B 	1D03
		LJUMP 	751H 			//074C 	3F51
		LDR 	58H,0 			//074D 	0858
		XORWR 	38H,0 			//074E 	0438
		BTSC 	STATUS,2 		//074F 	1503
		RET		 					//0750 	0004

		//;main.C: 774: }
		//;main.C: 782: if (knob_override_active) {
		LDR 	37H,0 			//0751 	0837
		BTSC 	STATUS,2 		//0752 	1503
		LJUMP 	759H 			//0753 	3F59

		//;main.C: 785: last_pin_speed = pin_speed;
		LDR 	59H,0 			//0754 	0859
		STR 	39H 			//0755 	01B9

		//;main.C: 786: last_pin_running = pin_running;
		LDR 	58H,0 			//0756 	0858
		STR 	38H 			//0757 	01B8
		RET		 					//0758 	0004

		//;main.C: 788: }
		//;main.C: 791: last_pin_speed = pin_speed;
		LDR 	59H,0 			//0759 	0859
		STR 	39H 			//075A 	01B9

		//;main.C: 792: last_pin_running = pin_running;
		LDR 	58H,0 			//075B 	0858
		STR 	38H 			//075C 	01B8

		//;main.C: 798: if (!pin_running) {
		LDR 	58H,0 			//075D 	0858
		BTSS 	STATUS,2 		//075E 	1D03
		LJUMP 	764H 			//075F 	3F64

		//;main.C: 799: knob_running = 0;
		CLRR 	41H 			//0760 	0141

		//;main.C: 800: knob_relay1 = 0;
		CLRR 	40H 			//0761 	0140

		//;main.C: 801: knob_relay2 = 0;
		CLRR 	3FH 			//0762 	013F

		//;main.C: 802: } else {
		LJUMP 	76CH 			//0763 	3F6C

		//;main.C: 803: knob_running = 1;
		CLRR 	41H 			//0764 	0141
		INCR	41H,1 			//0765 	09C1

		//;main.C: 804: knob_speed = pin_speed;
		LDR 	59H,0 			//0766 	0859
		STR 	6CH 			//0767 	01EC

		//;main.C: 805: knob_relay1 = actual_relay1;
		LDR 	47H,0 			//0768 	0847
		STR 	40H 			//0769 	01C0

		//;main.C: 806: knob_relay2 = actual_relay2;
		LDR 	46H,0 			//076A 	0846
		STR 	3FH 			//076B 	01BF
		LDWI 	0H 			//076C 	2A00

		//;main.C: 807: }
		//;main.C: 809: knob_dirty = 1;
		CLRR 	3EH 			//076D 	013E
		INCR	3EH,1 			//076E 	09BE

		//;main.C: 811: apply_motor_command(0);
		LJUMP 	5FBH 			//076F 	3DFB
		STR 	52H 			//0770 	01D2

		//;main.C: 397: unsigned char s1 = ((PORTB >> 6) & 0x01);
		LDR 	6H,0 			//0771 	0806
		STR 	4EH 			//0772 	01CE
		LDWI 	6H 			//0773 	2A06
		BCR 	STATUS,0 		//0774 	1003
		RRR	4EH,1 			//0775 	06CE
		ADDWI 	FFH 			//0776 	27FF
		BTSS 	STATUS,2 		//0777 	1D03
		LJUMP 	774H 			//0778 	3F74
		LDR 	4EH,0 			//0779 	084E
		STR 	4FH 			//077A 	01CF
		LDWI 	1H 			//077B 	2A01
		ANDWR 	4FH,1 			//077C 	02CF

		//;main.C: 398: unsigned char s2 = ((PORTC >> 1) & 0x01);
		BCR 	STATUS,0 		//077D 	1003
		RRR	7H,0 			//077E 	0607
		STR 	50H 			//077F 	01D0
		LDWI 	1H 			//0780 	2A01
		ANDWR 	50H,1 			//0781 	02D0

		//;main.C: 399: unsigned char s3 = ((PORTC >> 5) & 0x01);
		LDR 	7H,0 			//0782 	0807
		STR 	4EH 			//0783 	01CE
		LDWI 	5H 			//0784 	2A05
		BCR 	STATUS,0 		//0785 	1003
		RRR	4EH,1 			//0786 	06CE
		ADDWI 	FFH 			//0787 	27FF
		BTSS 	STATUS,2 		//0788 	1D03
		LJUMP 	785H 			//0789 	3F85
		LDR 	4EH,0 			//078A 	084E
		STR 	51H 			//078B 	01D1
		LDWI 	1H 			//078C 	2A01
		ANDWR 	51H,1 			//078D 	02D1

		//;main.C: 401: if (!s1 && !s2 && !s3) { *out_speed = 0; *out_running = 0; }
		LDR 	4FH,0 			//078E 	084F
		BTSS 	STATUS,2 		//078F 	1D03
		LJUMP 	79FH 			//0790 	3F9F
		LDR 	50H,0 			//0791 	0850
		BTSS 	STATUS,2 		//0792 	1D03
		LJUMP 	79FH 			//0793 	3F9F
		LDR 	51H,0 			//0794 	0851
		BTSS 	STATUS,2 		//0795 	1D03
		LJUMP 	79FH 			//0796 	3F9F
		LDR 	52H,0 			//0797 	0852
		STR 	FSR 			//0798 	0184
		BCR 	STATUS,7 		//0799 	1383
		CLRR 	INDF 			//079A 	0100
		LDR 	4DH,0 			//079B 	084D
		STR 	FSR 			//079C 	0184
		CLRR 	INDF 			//079D 	0100
		RET		 					//079E 	0004

		//;main.C: 402: else if ( s1 && !s2 && !s3) { *out_speed = 1; *out_running = 1; }
		LDR 	4FH,0 			//079F 	084F
		BTSC 	STATUS,2 		//07A0 	1503
		LJUMP 	7B2H 			//07A1 	3FB2
		LDR 	50H,0 			//07A2 	0850
		BTSS 	STATUS,2 		//07A3 	1D03
		LJUMP 	7B2H 			//07A4 	3FB2
		LDR 	51H,0 			//07A5 	0851
		BTSS 	STATUS,2 		//07A6 	1D03
		LJUMP 	7B2H 			//07A7 	3FB2
		LDR 	52H,0 			//07A8 	0852
		STR 	FSR 			//07A9 	0184
		BCR 	STATUS,7 		//07AA 	1383
		CLRR 	INDF 			//07AB 	0100
		INCR	INDF,1 			//07AC 	0980
		LDR 	4DH,0 			//07AD 	084D
		STR 	FSR 			//07AE 	0184
		CLRR 	INDF 			//07AF 	0100
		INCR	INDF,1 			//07B0 	0980
		RET		 					//07B1 	0004

		//;main.C: 403: else if (!s1 && s2 && !s3) { *out_speed = 2; *out_running = 1; }
		LDR 	4FH,0 			//07B2 	084F
		BTSS 	STATUS,2 		//07B3 	1D03
		LJUMP 	7BFH 			//07B4 	3FBF
		LDR 	50H,0 			//07B5 	0850
		BTSC 	STATUS,2 		//07B6 	1503
		LJUMP 	7BFH 			//07B7 	3FBF
		LDR 	51H,0 			//07B8 	0851
		BTSS 	STATUS,2 		//07B9 	1D03
		LJUMP 	7BFH 			//07BA 	3FBF
		LDR 	52H,0 			//07BB 	0852
		STR 	FSR 			//07BC 	0184
		LDWI 	2H 			//07BD 	2A02
		LJUMP 	7D6H 			//07BE 	3FD6

		//;main.C: 404: else if (!s1 && !s2 && s3) { *out_speed = 3; *out_running = 1; }
		LDR 	4FH,0 			//07BF 	084F
		BTSS 	STATUS,2 		//07C0 	1D03
		LJUMP 	7CCH 			//07C1 	3FCC
		LDR 	50H,0 			//07C2 	0850
		BTSS 	STATUS,2 		//07C3 	1D03
		LJUMP 	7CCH 			//07C4 	3FCC
		LDR 	51H,0 			//07C5 	0851
		BTSC 	STATUS,2 		//07C6 	1503
		LJUMP 	7CCH 			//07C7 	3FCC
		LDR 	52H,0 			//07C8 	0852
		STR 	FSR 			//07C9 	0184
		LDWI 	3H 			//07CA 	2A03
		LJUMP 	7D6H 			//07CB 	3FD6

		//;main.C: 405: else { *out_speed = 0xFF; *out_running = 0xFF; }
		LDR 	52H,0 			//07CC 	0852
		STR 	FSR 			//07CD 	0184
		LDWI 	FFH 			//07CE 	2AFF
		BCR 	STATUS,7 		//07CF 	1383
		STR 	INDF 			//07D0 	0180
		LDR 	4DH,0 			//07D1 	084D
		STR 	FSR 			//07D2 	0184
		LDWI 	FFH 			//07D3 	2AFF
		STR 	INDF 			//07D4 	0180
		RET		 					//07D5 	0004
		BCR 	STATUS,7 		//07D6 	1383
		STR 	INDF 			//07D7 	0180
		LDR 	4DH,0 			//07D8 	084D
		STR 	FSR 			//07D9 	0184
		CLRR 	INDF 			//07DA 	0100
		INCR	INDF,1 			//07DB 	0980
		RET		 					//07DC 	0004
		LDWI 	1H 			//07DD 	2A01
		STR 	6BH 			//07DE 	01EB
		LDWI 	3H 			//07DF 	2A03
		STR 	6CH 			//07E0 	01EC
		STR 	6DH 			//07E1 	01ED
		STR 	6EH 			//07E2 	01EE
		BCR 	STATUS,7 		//07E3 	1383
		LDWI 	A0H 			//07E4 	2AA0
		STR 	FSR 			//07E5 	0184
		LDWI 	C7H 			//07E6 	2AC7
		BCR 	PCLATH,5 		//07E7 	128A
		BCR 	PCLATH,4 		//07E8 	120A
		BCR 	PCLATH,3 		//07E9 	118A
		LCALL 	17H 			//07EA 	3017
		BCR 	PCLATH,5 		//07EB 	128A
		BCR 	PCLATH,4 		//07EC 	120A
		BCR 	PCLATH,3 		//07ED 	118A
		LDWI 	20H 			//07EE 	2A20
		STR 	FSR 			//07EF 	0184
		LDWI 	4DH 			//07F0 	2A4D
		BCR 	PCLATH,5 		//07F1 	128A
		BCR 	PCLATH,4 		//07F2 	120A
		BCR 	PCLATH,3 		//07F3 	118A
		LCALL 	17H 			//07F4 	3017
		CLRR 	78H 			//07F5 	0178
		CLRR 	79H 			//07F6 	0179
		CLRR 	7AH 			//07F7 	017A
		CLRR 	7BH 			//07F8 	017B
		CLRR 	7CH 			//07F9 	017C
		CLRR 	7DH 			//07FA 	017D
		CLRR 	STATUS 			//07FB 	0103
		BCR 	PCLATH,5 		//07FC 	128A
		BCR 	PCLATH,4 		//07FD 	120A
		BSR 	PCLATH,3 		//07FE 	198A
		LJUMP 	598H 			//07FF 	3D98
		ORG		0D3FH

		//;pwm.c: 17: TRISA &= ~(1 << 6);
		BCR 	5H,6 			//0D3F 	1305

		//;pwm.c: 18: ANSEL1 &= ~(1 << 6);
		BCR 	STATUS,5 		//0D40 	1283
		BSR 	STATUS,6 		//0D41 	1B03
		BCR 	1FH,6 			//0D42 	131F

		//;pwm.c: 21: T2CON1 |= (1 << 3);
		BCR 	STATUS,6 		//0D43 	1303
		BSR 	1FH,3 			//0D44 	199F

		//;pwm.c: 22: T2CON1 &= ~0x07;
		LDWI 	F8H 			//0D45 	2AF8
		ANDWR 	1FH,1 			//0D46 	029F

		//;pwm.c: 23: T2CON0 &= ~0x03;
		LDWI 	FCH 			//0D47 	2AFC
		ANDWR 	1EH,1 			//0D48 	029E

		//;pwm.c: 24: T2CON0 |= (1 << 0);
		BSR 	1EH,0 			//0D49 	181E

		//;pwm.c: 25: T2CON0 |= (1 << 2);
		BSR 	1EH,2 			//0D4A 	191E
		RET		 					//0D4B 	0004
		STR 	4DH 			//0D4C 	01CD

		//;comm.c: 70: if (uart == 0) {
		LDR 	4DH,0 			//0D4D 	084D
		BTSS 	STATUS,2 		//0D4E 	1D03
		LJUMP 	573H 			//0D4F 	3D73

		//;comm.c: 72: TRISB &= ~(1 << 3);
		BSR 	STATUS,5 		//0D50 	1A83
		BCR 	6H,3 			//0D51 	1186

		//;comm.c: 73: TRISB |= (1 << 2);
		BSR 	6H,2 			//0D52 	1906

		//;comm.c: 75: MSCON1 |= 0x02;
		BCR 	STATUS,5 		//0D53 	1283
		BSR 	STATUS,6 		//0D54 	1B03
		BSR 	1H,1 			//0D55 	1881

		//;comm.c: 76: WPUB |= (1 << 2);
		BSR 	STATUS,5 		//0D56 	1A83
		BCR 	STATUS,6 		//0D57 	1303
		BSR 	15H,2 			//0D58 	1915

		//;comm.c: 77: WPUB &= ~(1 << 3);
		BCR 	15H,3 			//0D59 	1195

		//;comm.c: 78: MSCON1 &= ~0x02;
		BCR 	STATUS,5 		//0D5A 	1283
		BSR 	STATUS,6 		//0D5B 	1B03
		BCR 	1H,1 			//0D5C 	1081

		//;comm.c: 80: PORTB &= ~(1 << 3);
		BCR 	STATUS,6 		//0D5D 	1303
		BCR 	6H,3 			//0D5E 	1186

		//;comm.c: 83: UR0CR1 = 0b00000110;
		LDWI 	6H 			//0D5F 	2A06
		BSR 	STATUS,5 		//0D60 	1A83
		BSR 	STATUS,6 		//0D61 	1B03
		STR 	7H 			//0D62 	0187

		//;comm.c: 84: UR0CR2 = 0x00;
		CLRR 	8H 			//0D63 	0108

		//;comm.c: 85: UR0BRRL = 104;
		LDWI 	68H 			//0D64 	2A68
		STR 	9H 			//0D65 	0189

		//;comm.c: 86: UR0EN = 1;
		BSR 	7H,0 			//0D66 	1807

		//;comm.c: 91: MSCON1 |= 0x02;
		BCR 	STATUS,5 		//0D67 	1283
		BSR 	1H,1 			//0D68 	1881

		//;comm.c: 92: COMAF1 &= ~((0b111 << 3) | 0b111);
		LDWI 	C0H 			//0D69 	2AC0
		BSR 	STATUS,5 		//0D6A 	1A83
		BCR 	STATUS,6 		//0D6B 	1303
		ANDWR 	6H,1 			//0D6C 	0286

		//;comm.c: 93: COMAF1 |= (0b101 << 3) | (0b101);
		LDWI 	2DH 			//0D6D 	2A2D
		IORWR 	6H,1 			//0D6E 	0386

		//;comm.c: 94: MSCON1 &= ~0x02;
		BCR 	STATUS,5 		//0D6F 	1283
		BSR 	STATUS,6 		//0D70 	1B03
		BCR 	1H,1 			//0D71 	1081

		//;comm.c: 95: }
		RET		 					//0D72 	0004

		//;comm.c: 96: else if (uart == 1) {
		DECRSZ 	4DH,0 		//0D73 	0E4D
		RET		 					//0D74 	0004

		//;comm.c: 98: TRISC &= ~(1 << 7);
		BSR 	STATUS,5 		//0D75 	1A83
		BCR 	7H,7 			//0D76 	1387

		//;comm.c: 99: TRISC |= (1 << 6);
		BSR 	7H,6 			//0D77 	1B07

		//;comm.c: 101: MSCON1 |= 0x02;
		BCR 	STATUS,5 		//0D78 	1283
		BSR 	STATUS,6 		//0D79 	1B03
		BSR 	1H,1 			//0D7A 	1881

		//;comm.c: 102: WPUC |= (1 << 6);
		BSR 	STATUS,5 		//0D7B 	1A83
		BCR 	STATUS,6 		//0D7C 	1303
		BSR 	16H,6 			//0D7D 	1B16

		//;comm.c: 103: WPUC &= ~(1 << 7);
		BCR 	16H,7 			//0D7E 	1396

		//;comm.c: 104: MSCON1 &= ~0x02;
		BCR 	STATUS,5 		//0D7F 	1283
		BSR 	STATUS,6 		//0D80 	1B03
		BCR 	1H,1 			//0D81 	1081

		//;comm.c: 106: PORTC &= ~(1 << 7);
		BCR 	STATUS,6 		//0D82 	1303
		BCR 	7H,7 			//0D83 	1387

		//;comm.c: 111: MSCON1 |= 0x02;
		BSR 	STATUS,6 		//0D84 	1B03
		BSR 	1H,1 			//0D85 	1881

		//;comm.c: 112: COMAF2 &= ~((0b11 << 3) | 0b11);
		LDWI 	E4H 			//0D86 	2AE4
		BSR 	STATUS,5 		//0D87 	1A83
		BCR 	STATUS,6 		//0D88 	1303
		ANDWR 	7H,1 			//0D89 	0287

		//;comm.c: 113: COMAF2 |= (0b00 << 3) | (0b10);
		BSR 	7H,1 			//0D8A 	1887

		//;comm.c: 114: MSCON1 &= ~0x02;
		BCR 	STATUS,5 		//0D8B 	1283
		BSR 	STATUS,6 		//0D8C 	1B03
		BCR 	1H,1 			//0D8D 	1081

		//;comm.c: 117: UR1CR1 = 0b00000110;
		LDWI 	6H 			//0D8E 	2A06
		BSR 	STATUS,5 		//0D8F 	1A83
		BCR 	STATUS,6 		//0D90 	1303
		STR 	12H 			//0D91 	0192

		//;comm.c: 118: UR1CR2 = 0x02;
		LDWI 	2H 			//0D92 	2A02
		STR 	13H 			//0D93 	0193

		//;comm.c: 119: UR1BRRL = 104;
		LDWI 	68H 			//0D94 	2A68
		STR 	14H 			//0D95 	0194

		//;comm.c: 120: UR1EN = 1;
		BSR 	12H,0 			//0D96 	1812
		RET		 					//0D97 	0004

		//;main.C: 989: SYS_INITIAL();
		BCR 	PCLATH,5 		//0D98 	128A
		BCR 	PCLATH,4 		//0D99 	120A
		BCR 	PCLATH,3 		//0D9A 	118A
		LCALL 	12EH 			//0D9B 	312E
		BCR 	PCLATH,5 		//0D9C 	128A
		BCR 	PCLATH,4 		//0D9D 	120A
		BSR 	PCLATH,3 		//0D9E 	198A

		//;main.C: 990: TIMER0_INITIAL();
		LDWI 	2H 			//0D9F 	2A02
		BSR 	STATUS,5 		//0DA0 	1A83
		BCR 	STATUS,6 		//0DA1 	1303
		STR 	1H 			//0DA2 	0181
		LDWI 	F6H 			//0DA3 	2AF6
		BCR 	STATUS,5 		//0DA4 	1283
		STR 	1H 			//0DA5 	0181
		BCR 	INTCON,2 		//0DA6 	110B
		BSR 	INTCON,5 		//0DA7 	1A8B

		//;main.C: 991: WDT_INITIAL();
		CLRWDT	 			//0DA8 	0001
		LDWI 	FH 			//0DA9 	2A0F
		BSR 	STATUS,5 		//0DAA 	1A83
		BCR 	STATUS,6 		//0DAB 	1303
		STR 	19H 			//0DAC 	0199

		//;main.C: 992: PWM3_BuzzerMode_Init();
		BCR 	PCLATH,5 		//0DAD 	128A
		BCR 	PCLATH,4 		//0DAE 	120A
		BSR 	PCLATH,3 		//0DAF 	198A
		LCALL 	53FH 			//0DB0 	353F
		BCR 	PCLATH,5 		//0DB1 	128A
		BCR 	PCLATH,4 		//0DB2 	120A
		BSR 	PCLATH,3 		//0DB3 	198A

		//;main.C: 993: PA_Level_Change_INITIAL();
		BSR 	STATUS,5 		//0DB4 	1A83
		BSR 	5H,5 			//0DB5 	1A85
		BCR 	INTCON,0 		//0DB6 	100B
		BSR 	18H,5 			//0DB7 	1A98
		BSR 	INTCON,3 		//0DB8 	198B

		//;main.C: 994: RF_Init();
		BCR 	PCLATH,5 		//0DB9 	128A
		BCR 	PCLATH,4 		//0DBA 	120A
		BCR 	PCLATH,3 		//0DBB 	118A
		LCALL 	1FH 			//0DBC 	301F
		BCR 	PCLATH,5 		//0DBD 	128A
		BCR 	PCLATH,4 		//0DBE 	120A
		BSR 	PCLATH,3 		//0DBF 	198A

		//;main.C: 995: UART_Init(1);
		LDWI 	1H 			//0DC0 	2A01
		BCR 	PCLATH,5 		//0DC1 	128A
		BCR 	PCLATH,4 		//0DC2 	120A
		BSR 	PCLATH,3 		//0DC3 	198A
		LCALL 	54CH 			//0DC4 	354C
		BCR 	PCLATH,5 		//0DC5 	128A
		BCR 	PCLATH,4 		//0DC6 	120A
		BSR 	PCLATH,3 		//0DC7 	198A

		//;main.C: 997: (TRISC &= ~(1 << 2));
		BSR 	STATUS,5 		//0DC8 	1A83
		BCR 	STATUS,6 		//0DC9 	1303
		BCR 	7H,2 			//0DCA 	1107

		//;main.C: 998: (TRISA &= ~(1 << 7));
		BCR 	5H,7 			//0DCB 	1385

		//;main.C: 999: (TRISA &= ~(1 << 6));
		BCR 	5H,6 			//0DCC 	1305

		//;main.C: 1001: load_paired_remote();
		BCR 	PCLATH,5 		//0DCD 	128A
		BCR 	PCLATH,4 		//0DCE 	120A
		BCR 	PCLATH,3 		//0DCF 	118A
		LCALL 	342H 			//0DD0 	3342
		BCR 	PCLATH,5 		//0DD1 	128A
		BCR 	PCLATH,4 		//0DD2 	120A
		BSR 	PCLATH,3 		//0DD3 	198A

		//;main.C: 1004: milliseconds = 0; tick_count = 0;
		BCR 	STATUS,5 		//0DD4 	1283
		CLRR 	20H 			//0DD5 	0120
		CLRR 	21H 			//0DD6 	0121
		CLRR 	22H 			//0DD7 	0122
		CLRR 	23H 			//0DD8 	0123
		CLRR 	4BH 			//0DD9 	014B

		//;main.C: 1005: uart1_rx_index = 0; uart1_data_ready = 0; uart1_last_byte = 0;
		CLRR 	7DH 			//0DDA 	017D
		CLRR 	4AH 			//0DDB 	014A
		CLRR 	49H 			//0DDC 	0149

		//;main.C: 1006: last_rf_code = 0; last_rf_time = 0;
		BSR 	STATUS,5 		//0DDD 	1A83
		CLRR 	43H 			//0DDE 	0143
		CLRR 	44H 			//0DDF 	0144
		CLRR 	45H 			//0DE0 	0145
		CLRR 	46H 			//0DE1 	0146

		//;main.C: 1007: relay1_state = 0; relay2_state = 0; start_stop_state = 0;
		CLRR 	3FH 			//0DE2 	013F
		CLRR 	40H 			//0DE3 	0140
		CLRR 	41H 			//0DE4 	0141
		CLRR 	42H 			//0DE5 	0142

		//;main.C: 1008: pairing_state = 0;
		BCR 	STATUS,5 		//0DE6 	1283

		//;main.C: 1010: power_on_time = 0;
		//;main.C: 1013: actual_running = 0; actual_speed = 3; actual_relay1 = 0; actual_relay2 =
		//+                          0;
		BCR 	PCLATH,5 		//0DE7 	128A
		BCR 	PCLATH,4 		//0DE8 	120A
		BCR 	PCLATH,3 		//0DE9 	118A
		LCALL 	737H 			//0DEA 	3737
		BCR 	PCLATH,5 		//0DEB 	128A
		BCR 	PCLATH,4 		//0DEC 	120A
		BSR 	PCLATH,3 		//0DED 	198A

		//;main.C: 1016: rf_running = 0; rf_speed = 3; rf_relay1 = 0; rf_relay2 = 0; rf_dirty = 0;
		//;main.C: 1017: knob_running= 0; knob_speed= 3; knob_relay1= 0; knob_relay2= 0; knob_dirt
		//+                          y = 0;
		LCALL 	632H 			//0DEE 	3632
		BCR 	PCLATH,5 		//0DEF 	128A
		BCR 	PCLATH,4 		//0DF0 	120A
		BSR 	PCLATH,3 		//0DF1 	198A

		//;main.C: 1023: last_pin_speed = 0;
		//;main.C: 1024: last_pin_running = 0;
		//;main.C: 1027: knob_override_active = 1;
		LCALL 	63FH 			//0DF2 	363F
		BCR 	PCLATH,5 		//0DF3 	128A
		BCR 	PCLATH,4 		//0DF4 	120A
		BSR 	PCLATH,3 		//0DF5 	198A

		//;main.C: 1029: PEIE = 1;
		BSR 	INTCON,6 		//0DF6 	1B0B

		//;main.C: 1030: GIE = 1;
		BSR 	INTCON,7 		//0DF7 	1B8B

		//;main.C: 1032: PORTC &= ~(1 << 2);
		BCR 	7H,2 			//0DF8 	1107

		//;main.C: 1033: PORTA &= ~(1 << 7);
		BCR 	5H,7 			//0DF9 	1385

		//;main.C: 1035: if (is_paired) {
		LDR 	3CH,0 			//0DFA 	083C
		BTSC 	STATUS,2 		//0DFB 	1503
		LJUMP 	5FFH 			//0DFC 	3DFF

		//;main.C: 1036: start_buzzer_seq(3);
		LDWI 	3H 			//0DFD 	2A03
		LJUMP 	600H 			//0DFE 	3E00

		//;main.C: 1037: } else {
		//;main.C: 1038: start_buzzer_seq(6);
		LDWI 	6H 			//0DFF 	2A06
		BCR 	PCLATH,5 		//0E00 	128A
		BCR 	PCLATH,4 		//0E01 	120A
		BCR 	PCLATH,3 		//0E02 	118A
		LCALL 	6C0H 			//0E03 	36C0
		BCR 	PCLATH,5 		//0E04 	128A
		BCR 	PCLATH,4 		//0E05 	120A
		BSR 	PCLATH,3 		//0E06 	198A

		//;main.C: 1039: }
		//;main.C: 1051: while (1) {
		CLRWDT	 			//0E07 	0001

		//;main.C: 1054: check_factory_reset();
		BCR 	PCLATH,5 		//0E08 	128A
		BCR 	PCLATH,4 		//0E09 	120A
		BCR 	PCLATH,3 		//0E0A 	118A
		LCALL 	189H 			//0E0B 	3189
		BCR 	PCLATH,5 		//0E0C 	128A
		BCR 	PCLATH,4 		//0E0D 	120A
		BSR 	PCLATH,3 		//0E0E 	198A

		//;main.C: 1056: knob_decode_input();
		BCR 	PCLATH,5 		//0E0F 	128A
		BCR 	PCLATH,4 		//0E10 	120A
		BCR 	PCLATH,3 		//0E11 	118A
		LCALL 	73FH 			//0E12 	373F
		BCR 	PCLATH,5 		//0E13 	128A
		BCR 	PCLATH,4 		//0E14 	120A
		BSR 	PCLATH,3 		//0E15 	198A

		//;main.C: 1058: if (msg_complete) {
		BCR 	STATUS,5 		//0E16 	1283
		LDR 	4CH,0 			//0E17 	084C
		BTSC 	STATUS,2 		//0E18 	1503
		LJUMP 	623H 			//0E19 	3E23

		//;main.C: 1059: GIE = 0;
		BCR 	INTCON,7 		//0E1A 	138B

		//;main.C: 1060: rf_decode_input();
		BCR 	PCLATH,5 		//0E1B 	128A
		BCR 	PCLATH,4 		//0E1C 	120A
		BCR 	PCLATH,3 		//0E1D 	118A
		LCALL 	3BCH 			//0E1E 	33BC
		BCR 	PCLATH,5 		//0E1F 	128A
		BCR 	PCLATH,4 		//0E20 	120A
		BSR 	PCLATH,3 		//0E21 	198A

		//;main.C: 1061: GIE = 1;
		BSR 	INTCON,7 		//0E22 	1B8B

		//;main.C: 1062: }
		//;main.C: 1064: process_uart_rx();
		BCR 	PCLATH,5 		//0E23 	128A
		BCR 	PCLATH,4 		//0E24 	120A
		BCR 	PCLATH,3 		//0E25 	118A
		LCALL 	5A1H 			//0E26 	35A1
		BCR 	PCLATH,5 		//0E27 	128A
		BCR 	PCLATH,4 		//0E28 	120A
		BSR 	PCLATH,3 		//0E29 	198A

		//;main.C: 1066: update_buzzer();
		BCR 	PCLATH,5 		//0E2A 	128A
		BCR 	PCLATH,4 		//0E2B 	120A
		BSR 	PCLATH,3 		//0E2C 	198A
		LCALL 	647H 			//0E2D 	3647
		BCR 	PCLATH,5 		//0E2E 	128A
		BCR 	PCLATH,4 		//0E2F 	120A
		BSR 	PCLATH,3 		//0E30 	198A
		LJUMP 	607H 			//0E31 	3E07
		LDWI 	3H 			//0E32 	2A03
		CLRR 	48H 			//0E33 	0148
		STR 	6EH 			//0E34 	01EE
		CLRR 	47H 			//0E35 	0147
		CLRR 	46H 			//0E36 	0146
		CLRR 	45H 			//0E37 	0145
		STR 	6DH 			//0E38 	01ED
		CLRR 	44H 			//0E39 	0144
		CLRR 	43H 			//0E3A 	0143
		CLRR 	42H 			//0E3B 	0142
		CLRR 	41H 			//0E3C 	0141
		STR 	6CH 			//0E3D 	01EC
		RET		 					//0E3E 	0004
		CLRR 	40H 			//0E3F 	0140
		CLRR 	3FH 			//0E40 	013F
		CLRR 	3EH 			//0E41 	013E
		CLRR 	39H 			//0E42 	0139
		CLRR 	38H 			//0E43 	0138
		CLRR 	37H 			//0E44 	0137
		INCR	37H,1 			//0E45 	09B7
		RET		 					//0E46 	0004

		//;main.C: 328: uint32_t now = millis_fast();
		BCR 	STATUS,5 		//0E47 	1283
		LDR 	23H,0 			//0E48 	0823
		STR 	50H 			//0E49 	01D0
		LDR 	22H,0 			//0E4A 	0822
		STR 	4FH 			//0E4B 	01CF
		LDR 	21H,0 			//0E4C 	0821
		STR 	4EH 			//0E4D 	01CE
		LDR 	20H,0 			//0E4E 	0820
		STR 	4DH 			//0E4F 	01CD
		LDR 	50H,0 			//0E50 	0850
		STR 	54H 			//0E51 	01D4
		LDR 	4FH,0 			//0E52 	084F
		STR 	53H 			//0E53 	01D3
		LDR 	4EH,0 			//0E54 	084E
		STR 	52H 			//0E55 	01D2
		LDR 	4DH,0 			//0E56 	084D
		STR 	51H 			//0E57 	01D1

		//;main.C: 329: uint32_t elapsed = now - buzzer_step_start;
		LDR 	54H,0 			//0E58 	0854
		STR 	58H 			//0E59 	01D8
		LDR 	53H,0 			//0E5A 	0853
		STR 	57H 			//0E5B 	01D7
		LDR 	52H,0 			//0E5C 	0852
		STR 	56H 			//0E5D 	01D6
		LDR 	51H,0 			//0E5E 	0851
		STR 	55H 			//0E5F 	01D5
		BSR 	STATUS,5 		//0E60 	1A83
		LDR 	2FH,0 			//0E61 	082F
		BCR 	STATUS,5 		//0E62 	1283
		SUBWR 	55H,1 			//0E63 	0CD5
		BSR 	STATUS,5 		//0E64 	1A83
		LDR 	30H,0 			//0E65 	0830
		BTSS 	STATUS,0 		//0E66 	1C03
		INCRSZ 	30H,0 		//0E67 	0A30
		LJUMP 	66AH 			//0E68 	3E6A
		LJUMP 	66CH 			//0E69 	3E6C
		BCR 	STATUS,5 		//0E6A 	1283
		SUBWR 	56H,1 			//0E6B 	0CD6
		BSR 	STATUS,5 		//0E6C 	1A83
		LDR 	31H,0 			//0E6D 	0831
		BTSS 	STATUS,0 		//0E6E 	1C03
		INCRSZ 	31H,0 		//0E6F 	0A31
		LJUMP 	672H 			//0E70 	3E72
		LJUMP 	674H 			//0E71 	3E74
		BCR 	STATUS,5 		//0E72 	1283
		SUBWR 	57H,1 			//0E73 	0CD7
		BSR 	STATUS,5 		//0E74 	1A83
		LDR 	32H,0 			//0E75 	0832
		BTSS 	STATUS,0 		//0E76 	1C03
		INCRSZ 	32H,0 		//0E77 	0A32
		LJUMP 	67AH 			//0E78 	3E7A
		LJUMP 	67CH 			//0E79 	3E7C
		BCR 	STATUS,5 		//0E7A 	1283
		SUBWR 	58H,1 			//0E7B 	0CD8
		BCR 	STATUS,5 		//0E7C 	1283

		//;main.C: 331: switch (buzzer_state) {
		LJUMP 	7CBH 			//0E7D 	3FCB
		LCALL 	7E9H 			//0E7E 	37E9
		BCR 	PCLATH,5 		//0E7F 	128A
		BCR 	PCLATH,4 		//0E80 	120A
		BSR 	PCLATH,3 		//0E81 	198A
		LDR 	58H,0 			//0E82 	0858
		BTSS 	STATUS,2 		//0E83 	1D03
		LJUMP 	690H 			//0E84 	3E90
		LDR 	57H,0 			//0E85 	0857
		BTSS 	STATUS,2 		//0E86 	1D03
		LJUMP 	690H 			//0E87 	3E90
		LDWI 	1H 			//0E88 	2A01
		SUBWR 	56H,0 			//0E89 	0C56
		BTSS 	STATUS,2 		//0E8A 	1D03
		LJUMP 	68EH 			//0E8B 	3E8E
		LDWI 	90H 			//0E8C 	2A90
		SUBWR 	55H,0 			//0E8D 	0C55
		BTSS 	STATUS,0 		//0E8E 	1C03
		RET		 					//0E8F 	0004
		INCR	3AH,1 			//0E90 	09BA
		LDR 	54H,0 			//0E91 	0854
		BSR 	STATUS,5 		//0E92 	1A83
		STR 	32H 			//0E93 	01B2
		BCR 	STATUS,5 		//0E94 	1283
		LDR 	53H,0 			//0E95 	0853
		BSR 	STATUS,5 		//0E96 	1A83
		STR 	31H 			//0E97 	01B1
		BCR 	STATUS,5 		//0E98 	1283
		LDR 	52H,0 			//0E99 	0852
		BSR 	STATUS,5 		//0E9A 	1A83
		STR 	30H 			//0E9B 	01B0
		BCR 	STATUS,5 		//0E9C 	1283
		LDR 	51H,0 			//0E9D 	0851
		BSR 	STATUS,5 		//0E9E 	1A83
		STR 	2FH 			//0E9F 	01AF
		RET		 					//0EA0 	0004
		LCALL 	7F5H 			//0EA1 	37F5
		BCR 	PCLATH,5 		//0EA2 	128A
		BCR 	PCLATH,4 		//0EA3 	120A
		BSR 	PCLATH,3 		//0EA4 	198A
		LJUMP 	682H 			//0EA5 	3E82
		LCALL 	7E3H 			//0EA6 	37E3
		BCR 	PCLATH,5 		//0EA7 	128A
		BCR 	PCLATH,4 		//0EA8 	120A
		BSR 	PCLATH,3 		//0EA9 	198A
		LJUMP 	682H 			//0EAA 	3E82
		LCALL 	7EFH 			//0EAB 	37EF
		BCR 	PCLATH,5 		//0EAC 	128A
		BCR 	PCLATH,4 		//0EAD 	120A
		BSR 	PCLATH,3 		//0EAE 	198A
		LDR 	58H,0 			//0EAF 	0858
		BTSS 	STATUS,2 		//0EB0 	1D03
		LJUMP 	6BDH 			//0EB1 	3EBD
		LDR 	57H,0 			//0EB2 	0857
		BTSS 	STATUS,2 		//0EB3 	1D03
		LJUMP 	6BDH 			//0EB4 	3EBD
		LDWI 	2H 			//0EB5 	2A02
		SUBWR 	56H,0 			//0EB6 	0C56
		BTSS 	STATUS,2 		//0EB7 	1D03
		LJUMP 	6BBH 			//0EB8 	3EBB
		LDWI 	58H 			//0EB9 	2A58
		SUBWR 	55H,0 			//0EBA 	0C55
		BTSS 	STATUS,0 		//0EBB 	1C03
		RET		 					//0EBC 	0004
		BSR 	STATUS,5 		//0EBD 	1A83
		BCR 	1EH,7 			//0EBE 	139E
		BCR 	STATUS,5 		//0EBF 	1283
		CLRR 	3BH 			//0EC0 	013B
		RET		 					//0EC1 	0004
		LDR 	3AH,0 			//0EC2 	083A
		XORWI 	0H 			//0EC3 	2600
		BTSC 	STATUS,2 		//0EC4 	1503
		LJUMP 	67EH 			//0EC5 	3E7E
		XORWI 	1H 			//0EC6 	2601
		BTSC 	STATUS,2 		//0EC7 	1503
		LJUMP 	6A1H 			//0EC8 	3EA1
		XORWI 	3H 			//0EC9 	2603
		BTSC 	STATUS,2 		//0ECA 	1503
		LJUMP 	6A6H 			//0ECB 	3EA6
		XORWI 	1H 			//0ECC 	2601
		BTSC 	STATUS,2 		//0ECD 	1503
		LJUMP 	6ABH 			//0ECE 	3EAB
		LJUMP 	7E2H 			//0ECF 	3FE2
		LCALL 	7F5H 			//0ED0 	37F5
		BCR 	PCLATH,5 		//0ED1 	128A
		BCR 	PCLATH,4 		//0ED2 	120A
		BSR 	PCLATH,3 		//0ED3 	198A
		LJUMP 	682H 			//0ED4 	3E82
		LCALL 	7E3H 			//0ED5 	37E3
		BCR 	PCLATH,5 		//0ED6 	128A
		BCR 	PCLATH,4 		//0ED7 	120A
		BSR 	PCLATH,3 		//0ED8 	198A
		LJUMP 	682H 			//0ED9 	3E82
		LCALL 	7EFH 			//0EDA 	37EF
		BCR 	PCLATH,5 		//0EDB 	128A
		BCR 	PCLATH,4 		//0EDC 	120A
		BSR 	PCLATH,3 		//0EDD 	198A
		LJUMP 	682H 			//0EDE 	3E82
		LCALL 	7E9H 			//0EDF 	37E9
		BCR 	PCLATH,5 		//0EE0 	128A
		BCR 	PCLATH,4 		//0EE1 	120A
		BSR 	PCLATH,3 		//0EE2 	198A
		LJUMP 	6AFH 			//0EE3 	3EAF
		LDR 	3AH,0 			//0EE4 	083A
		XORWI 	0H 			//0EE5 	2600
		BTSC 	STATUS,2 		//0EE6 	1503
		LJUMP 	6D0H 			//0EE7 	3ED0
		XORWI 	1H 			//0EE8 	2601
		BTSC 	STATUS,2 		//0EE9 	1503
		LJUMP 	6D5H 			//0EEA 	3ED5
		XORWI 	3H 			//0EEB 	2603
		BTSC 	STATUS,2 		//0EEC 	1503
		LJUMP 	6DAH 			//0EED 	3EDA
		XORWI 	1H 			//0EEE 	2601
		BTSC 	STATUS,2 		//0EEF 	1503
		LJUMP 	6DFH 			//0EF0 	3EDF
		LJUMP 	7E2H 			//0EF1 	3FE2
		LCALL 	7E9H 			//0EF2 	37E9
		BCR 	PCLATH,5 		//0EF3 	128A
		BCR 	PCLATH,4 		//0EF4 	120A
		BSR 	PCLATH,3 		//0EF5 	198A
		LJUMP 	791H 			//0EF6 	3F91
		LCALL 	7E3H 			//0EF7 	37E3
		BCR 	PCLATH,5 		//0EF8 	128A
		BCR 	PCLATH,4 		//0EF9 	120A
		BSR 	PCLATH,3 		//0EFA 	198A
		LDR 	58H,0 			//0EFB 	0858
		BTSS 	STATUS,2 		//0EFC 	1D03
		LJUMP 	6BDH 			//0EFD 	3EBD
		LDR 	57H,0 			//0EFE 	0857
		BTSS 	STATUS,2 		//0EFF 	1D03
		LJUMP 	6BDH 			//0F00 	3EBD
		LDWI 	3H 			//0F01 	2A03
		SUBWR 	56H,0 			//0F02 	0C56
		BTSS 	STATUS,2 		//0F03 	1D03
		LJUMP 	6BBH 			//0F04 	3EBB
		LDWI 	20H 			//0F05 	2A20
		LJUMP 	6BAH 			//0F06 	3EBA
		LDR 	3AH,0 			//0F07 	083A
		XORWI 	0H 			//0F08 	2600
		BTSC 	STATUS,2 		//0F09 	1503
		LJUMP 	6F2H 			//0F0A 	3EF2
		XORWI 	1H 			//0F0B 	2601
		BTSC 	STATUS,2 		//0F0C 	1503
		LJUMP 	6F7H 			//0F0D 	3EF7
		LJUMP 	7E2H 			//0F0E 	3FE2
		LCALL 	7EFH 			//0F0F 	37EF
		BCR 	PCLATH,5 		//0F10 	128A
		BCR 	PCLATH,4 		//0F11 	120A
		BSR 	PCLATH,3 		//0F12 	198A
		LJUMP 	71DH 			//0F13 	3F1D
		LCALL 	7F5H 			//0F14 	37F5
		BCR 	PCLATH,5 		//0F15 	128A
		BCR 	PCLATH,4 		//0F16 	120A
		BSR 	PCLATH,3 		//0F17 	198A
		LJUMP 	71DH 			//0F18 	3F1D
		LCALL 	7E3H 			//0F19 	37E3
		BCR 	PCLATH,5 		//0F1A 	128A
		BCR 	PCLATH,4 		//0F1B 	120A
		BSR 	PCLATH,3 		//0F1C 	198A
		LDR 	58H,0 			//0F1D 	0858
		BTSS 	STATUS,2 		//0F1E 	1D03
		LJUMP 	690H 			//0F1F 	3E90
		LDR 	57H,0 			//0F20 	0857
		BTSS 	STATUS,2 		//0F21 	1D03
		LJUMP 	690H 			//0F22 	3E90
		LDR 	56H,0 			//0F23 	0856
		BTSS 	STATUS,2 		//0F24 	1D03
		LJUMP 	690H 			//0F25 	3E90
		LDWI 	96H 			//0F26 	2A96
		LJUMP 	68DH 			//0F27 	3E8D
		LCALL 	7E9H 			//0F28 	37E9
		BCR 	PCLATH,5 		//0F29 	128A
		BCR 	PCLATH,4 		//0F2A 	120A
		BSR 	PCLATH,3 		//0F2B 	198A
		LDR 	58H,0 			//0F2C 	0858
		BTSS 	STATUS,2 		//0F2D 	1D03
		LJUMP 	6BDH 			//0F2E 	3EBD
		LDR 	57H,0 			//0F2F 	0857
		BTSS 	STATUS,2 		//0F30 	1D03
		LJUMP 	6BDH 			//0F31 	3EBD
		LDWI 	1H 			//0F32 	2A01
		SUBWR 	56H,0 			//0F33 	0C56
		BTSS 	STATUS,2 		//0F34 	1D03
		LJUMP 	6BBH 			//0F35 	3EBB
		LDWI 	2CH 			//0F36 	2A2C
		LJUMP 	6BAH 			//0F37 	3EBA
		LDR 	3AH,0 			//0F38 	083A
		XORWI 	0H 			//0F39 	2600
		BTSC 	STATUS,2 		//0F3A 	1503
		LJUMP 	70FH 			//0F3B 	3F0F
		XORWI 	1H 			//0F3C 	2601
		BTSC 	STATUS,2 		//0F3D 	1503
		LJUMP 	714H 			//0F3E 	3F14
		XORWI 	3H 			//0F3F 	2603
		BTSC 	STATUS,2 		//0F40 	1503
		LJUMP 	719H 			//0F41 	3F19
		XORWI 	1H 			//0F42 	2601
		BTSC 	STATUS,2 		//0F43 	1503
		LJUMP 	728H 			//0F44 	3F28
		LJUMP 	7E2H 			//0F45 	3FE2
		LCALL 	7E3H 			//0F46 	37E3
		BCR 	PCLATH,5 		//0F47 	128A
		BCR 	PCLATH,4 		//0F48 	120A
		BSR 	PCLATH,3 		//0F49 	198A
		LJUMP 	79FH 			//0F4A 	3F9F
		BSR 	STATUS,5 		//0F4B 	1A83
		BCR 	1EH,7 			//0F4C 	139E
		LJUMP 	79EH 			//0F4D 	3F9E
		LCALL 	7E3H 			//0F4E 	37E3
		BCR 	PCLATH,5 		//0F4F 	128A
		BCR 	PCLATH,4 		//0F50 	120A
		BSR 	PCLATH,3 		//0F51 	198A
		LJUMP 	79FH 			//0F52 	3F9F
		BSR 	STATUS,5 		//0F53 	1A83
		BCR 	1EH,7 			//0F54 	139E
		LJUMP 	79EH 			//0F55 	3F9E
		LCALL 	7E9H 			//0F56 	37E9
		BCR 	PCLATH,5 		//0F57 	128A
		BCR 	PCLATH,4 		//0F58 	120A
		BSR 	PCLATH,3 		//0F59 	198A
		LJUMP 	7AEH 			//0F5A 	3FAE
		LDR 	3AH,0 			//0F5B 	083A
		XORWI 	0H 			//0F5C 	2600
		BTSC 	STATUS,2 		//0F5D 	1503
		LJUMP 	746H 			//0F5E 	3F46
		XORWI 	1H 			//0F5F 	2601
		BTSC 	STATUS,2 		//0F60 	1503
		LJUMP 	74BH 			//0F61 	3F4B
		XORWI 	3H 			//0F62 	2603
		BTSC 	STATUS,2 		//0F63 	1503
		LJUMP 	74EH 			//0F64 	3F4E
		XORWI 	1H 			//0F65 	2601
		BTSC 	STATUS,2 		//0F66 	1503
		LJUMP 	753H 			//0F67 	3F53
		XORWI 	7H 			//0F68 	2607
		BTSC 	STATUS,2 		//0F69 	1503
		LJUMP 	756H 			//0F6A 	3F56
		LJUMP 	7E2H 			//0F6B 	3FE2
		LCALL 	7F5H 			//0F6C 	37F5
		BCR 	PCLATH,5 		//0F6D 	128A
		BCR 	PCLATH,4 		//0F6E 	120A
		BSR 	PCLATH,3 		//0F6F 	198A
		LDR 	58H,0 			//0F70 	0858
		BTSS 	STATUS,2 		//0F71 	1D03
		LJUMP 	690H 			//0F72 	3E90
		LDR 	57H,0 			//0F73 	0857
		BTSS 	STATUS,2 		//0F74 	1D03
		LJUMP 	690H 			//0F75 	3E90
		LDWI 	1H 			//0F76 	2A01
		SUBWR 	56H,0 			//0F77 	0C56
		BTSS 	STATUS,2 		//0F78 	1D03
		LJUMP 	68EH 			//0F79 	3E8E
		LDWI 	2CH 			//0F7A 	2A2C
		LJUMP 	68DH 			//0F7B 	3E8D
		LJUMP 	6ABH 			//0F7C 	3EAB
		LDR 	3AH,0 			//0F7D 	083A
		XORWI 	0H 			//0F7E 	2600
		BTSC 	STATUS,2 		//0F7F 	1503
		LJUMP 	76CH 			//0F80 	3F6C
		XORWI 	1H 			//0F81 	2601
		BTSC 	STATUS,2 		//0F82 	1503
		LJUMP 	77CH 			//0F83 	3F7C
		LJUMP 	7E2H 			//0F84 	3FE2
		LCALL 	7E9H 			//0F85 	37E9
		BCR 	PCLATH,5 		//0F86 	128A
		BCR 	PCLATH,4 		//0F87 	120A
		BSR 	PCLATH,3 		//0F88 	198A
		LJUMP 	791H 			//0F89 	3F91
		BSR 	STATUS,5 		//0F8A 	1A83
		BCR 	1EH,7 			//0F8B 	139E
		LJUMP 	79EH 			//0F8C 	3F9E
		LCALL 	7E3H 			//0F8D 	37E3
		BCR 	PCLATH,5 		//0F8E 	128A
		BCR 	PCLATH,4 		//0F8F 	120A
		BSR 	PCLATH,3 		//0F90 	198A
		LDR 	58H,0 			//0F91 	0858
		BTSS 	STATUS,2 		//0F92 	1D03
		LJUMP 	690H 			//0F93 	3E90
		LDR 	57H,0 			//0F94 	0857
		BTSS 	STATUS,2 		//0F95 	1D03
		LJUMP 	690H 			//0F96 	3E90
		LDR 	56H,0 			//0F97 	0856
		BTSS 	STATUS,2 		//0F98 	1D03
		LJUMP 	690H 			//0F99 	3E90
		LDWI 	C8H 			//0F9A 	2AC8
		LJUMP 	68DH 			//0F9B 	3E8D
		BSR 	STATUS,5 		//0F9C 	1A83
		BCR 	1EH,7 			//0F9D 	139E
		BCR 	STATUS,5 		//0F9E 	1283
		LDR 	58H,0 			//0F9F 	0858
		BTSS 	STATUS,2 		//0FA0 	1D03
		LJUMP 	690H 			//0FA1 	3E90
		LDR 	57H,0 			//0FA2 	0857
		BTSS 	STATUS,2 		//0FA3 	1D03
		LJUMP 	690H 			//0FA4 	3E90
		LDR 	56H,0 			//0FA5 	0856
		BTSS 	STATUS,2 		//0FA6 	1D03
		LJUMP 	690H 			//0FA7 	3E90
		LDWI 	64H 			//0FA8 	2A64
		LJUMP 	68DH 			//0FA9 	3E8D
		LCALL 	7EFH 			//0FAA 	37EF
		BCR 	PCLATH,5 		//0FAB 	128A
		BCR 	PCLATH,4 		//0FAC 	120A
		BSR 	PCLATH,3 		//0FAD 	198A
		LDR 	58H,0 			//0FAE 	0858
		BTSS 	STATUS,2 		//0FAF 	1D03
		LJUMP 	6BDH 			//0FB0 	3EBD
		LDR 	57H,0 			//0FB1 	0857
		BTSS 	STATUS,2 		//0FB2 	1D03
		LJUMP 	6BDH 			//0FB3 	3EBD
		LDWI 	1H 			//0FB4 	2A01
		SUBWR 	56H,0 			//0FB5 	0C56
		BTSS 	STATUS,2 		//0FB6 	1D03
		LJUMP 	6BBH 			//0FB7 	3EBB
		LDWI 	F4H 			//0FB8 	2AF4
		LJUMP 	6BAH 			//0FB9 	3EBA
		LDR 	3AH,0 			//0FBA 	083A
		XORWI 	0H 			//0FBB 	2600
		BTSC 	STATUS,2 		//0FBC 	1503
		LJUMP 	785H 			//0FBD 	3F85
		XORWI 	1H 			//0FBE 	2601
		BTSC 	STATUS,2 		//0FBF 	1503
		LJUMP 	78AH 			//0FC0 	3F8A
		XORWI 	3H 			//0FC1 	2603
		BTSC 	STATUS,2 		//0FC2 	1503
		LJUMP 	78DH 			//0FC3 	3F8D
		XORWI 	1H 			//0FC4 	2601
		BTSC 	STATUS,2 		//0FC5 	1503
		LJUMP 	79CH 			//0FC6 	3F9C
		XORWI 	7H 			//0FC7 	2607
		BTSC 	STATUS,2 		//0FC8 	1503
		LJUMP 	7AAH 			//0FC9 	3FAA
		LJUMP 	7E2H 			//0FCA 	3FE2
		LDR 	3BH,0 			//0FCB 	083B
		XORWI 	1H 			//0FCC 	2601
		BTSC 	STATUS,2 		//0FCD 	1503
		LJUMP 	6C2H 			//0FCE 	3EC2
		XORWI 	3H 			//0FCF 	2603
		BTSC 	STATUS,2 		//0FD0 	1503
		LJUMP 	6E4H 			//0FD1 	3EE4
		XORWI 	1H 			//0FD2 	2601
		BTSC 	STATUS,2 		//0FD3 	1503
		LJUMP 	707H 			//0FD4 	3F07
		XORWI 	7H 			//0FD5 	2607
		BTSC 	STATUS,2 		//0FD6 	1503
		LJUMP 	738H 			//0FD7 	3F38
		XORWI 	1H 			//0FD8 	2601
		BTSC 	STATUS,2 		//0FD9 	1503
		LJUMP 	75BH 			//0FDA 	3F5B
		XORWI 	3H 			//0FDB 	2603
		BTSC 	STATUS,2 		//0FDC 	1503
		LJUMP 	77DH 			//0FDD 	3F7D
		XORWI 	1H 			//0FDE 	2601
		BTSC 	STATUS,2 		//0FDF 	1503
		LJUMP 	7BAH 			//0FE0 	3FBA
		LJUMP 	7E2H 			//0FE1 	3FE2
		RET		 					//0FE2 	0004
		LDWI 	40H 			//0FE3 	2A40
		BCR 	STATUS,5 		//0FE4 	1283
		STR 	4DH 			//0FE5 	01CD
		LDWI 	3H 			//0FE6 	2A03
		STR 	4EH 			//0FE7 	01CE
		LJUMP 	7FBH 			//0FE8 	3FFB
		LDWI 	7AH 			//0FE9 	2A7A
		BCR 	STATUS,5 		//0FEA 	1283
		STR 	4DH 			//0FEB 	01CD
		LDWI 	2H 			//0FEC 	2A02
		STR 	4EH 			//0FED 	01CE
		LJUMP 	7FBH 			//0FEE 	3FFB
		LDWI 	E1H 			//0FEF 	2AE1
		BCR 	STATUS,5 		//0FF0 	1283
		STR 	4DH 			//0FF1 	01CD
		LDWI 	4H 			//0FF2 	2A04
		STR 	4EH 			//0FF3 	01CE
		LJUMP 	7FBH 			//0FF4 	3FFB
		LDWI 	1BH 			//0FF5 	2A1B
		BCR 	STATUS,5 		//0FF6 	1283
		STR 	4DH 			//0FF7 	01CD
		LDWI 	4H 			//0FF8 	2A04
		STR 	4EH 			//0FF9 	01CE
		LJUMP 	7FBH 			//0FFA 	3FFB

		//;pwm.c: 33: PR2H = (pr2 >> 8) & 0xFF;
		LDR 	4EH,0 			//0FFB 	084E
		STR 	18H 			//0FFC 	0198

		//;pwm.c: 34: PR2L = pr2 & 0xFF;
		LDR 	4DH,0 			//0FFD 	084D
		STR 	17H 			//0FFE 	0197
		RET		 					//0FFF 	0004
			END
