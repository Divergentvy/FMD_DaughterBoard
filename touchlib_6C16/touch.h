/**
  **************************************************************************************************************
  * @file    	    touch.h
  * @author  	    FMD AE
  * @brief   	    库头文件
  * @version 	    V1.0.2           
  * @data		      2024-11-26
  **************************************************************************************************************
  * @attention
  * COPYRIGHT (C) 2024 Fremont Micro Devices Corporation All rights reserved.
  *    This software is provided by the copyright holders and contributors,and the
  *software is believed to be accurate and reliable. However, Fremont Micro Devices
  *Corporation assumes no responsibility for the consequences of use of such
  *software or for any infringement of patents of other rights of third parties,
  *which may result from its use. No license is granted by implication or otherwise
  *under any patent rights of Fremont Micro Devices Corporation.
  ***************************************************************************************************************
  */  
  
/****************************************************************************************************************
  * @芯片资源
  * 1. Device: FT62FCCX
  * 2. Memory: Flash 12kX14b, EEPROM 128X8b, SRAM 616X8b
  * @库使用资源说明:
  * 1. TIMER3、TIMER1
  * 2. LVD
  *
  * 3.SRAM指定地址:
  *	 指定地址 特殊变量应用定义：0x20、0x21、0x68 ~ 0x6F
  ***************************************************************************************************************
  */  


//////////////////////////////////////////////////////////////////////
#ifndef _TOUCH_H
#define _TOUCH_H
#define TOUCH_LIB_VERSION        V1.0.2
//{{VERSION_DEFINE
//}}VERSION_DEFINE
///////////头文件/////////////////////////////////////
#include <string.h>
#include "SYSCFG.h"
//{{CONST_DEFINE
#define TOUCH_TOOL_VERSION    V2.0.3.7

//#define TOUCH_DEBUG
//#define _DEF_LOW_POWER
#define  TX									PC5
#define  RX									PC6
/////////系统时钟定义//////////////////////////////////////
#define	SYS_OSCCON							0B01110001 //16M
#ifdef	TOUCH_DEBUG
	#define TRISA_CONFIG					0B11111111 
	#define TRISB_CONFIG					0B11111111 
	#define TRISC_CONFIG					0B11011111 
	#define	TRISD_CONFIG					0B11111111 
#else
	#define TRISA_CONFIG					0B00000000 
	#define TRISB_CONFIG					0B00000000 
	#define TRISC_CONFIG					0B00000000 
	#define TRISD_CONFIG					0B00101000 
#endif

//}}CONST_DEFINE

//{{KEY_DEFINE
/////////按键对应芯片KEYIO映射定义//////////////////////////
#define   KEY0_INDEX_MAP       2

#define   KEY_NUMBER             1  //按键数
//}}KEY_DEFINE

//{{KEY_ONOFF_VALUE
/////////////按键有效阀值////////////////////////////////////
#define   KEY0_ON                204  //取值>=0

///////////按键无效阀值//////////////////////////////////////
#define   KEY0_OFF               136
//}}KEY_ONOFF_VALUE

//{{OTHER_CONST_PARAMS
//////////采集数据处理相关定义///////////////////////////////////////////
#define   LOCAL_FILTER               3     //多按键滤波次数,MAX=4,<=LOCAL_FILTER_SAMPLES
#define   LOCAL_FILTER_SAMPLES       4     //多按键滤波采样次数,MAX=4
#define   CS_FILTER                  3     //CS按键滤波次数,MAX=8,<=CS_FILTER_SAMPLES
#define   CS_FILTER_SAMPLES          4     //CS按键滤波采样次数,MAX=8
#define   BL_SLOW_DOWN_SPEED         126     //慢速向下更新速度，越大越慢，MAX=127
#define   BL_SLOW_UP_SPEED           126     //慢速向上更新速度，越大越慢，MAX=127，<=BL_SLOW_DOWN_SPEED
#define   BL_SLOW_DIFF_COEFF         63                  //慢速更新难度系数，越大难度越小
#define   BL_CATCHUP_DOWN_SPEED      254     //快速向下更新速度，越大越慢，MAX=254
#define   BL_CATCHUP_UP_SPEED        254     //快速向上更新速度，越大越慢，MAX=254
#define   BL_CATCHUP_DIFF_COEFF      5                    //快速更新难度系数，越大难度越小
#define	MEANTIME_MAX_KEY_NUM       KEY_NUMBER  

//////////正常状态或CS模式下的条件判定///////////////////////////////////////////
#define   RESONANCE_DATA_FILTER      0    
#define   RESONANCE_TIME			2500     

#define   MULTIPLE                   40    //放大倍数
#define   CS_ON_FACTOR               20    //整体信噪比
#define   CS_OFF_FACTOR              20    //整体信噪比
//}}OTHER_CONST_PARAMS
#ifdef _DEF_LOW_POWER
////////低功耗定义///////////////////////////////////////////////////
//睡眠模式下的基线更新
#define	SLEEP_BL_UPDATA_SPEED				8
//多少次无按键按下进入低功耗,处理所有按键计一次
#define	SLEEP_MODE_WAIT_NUMBER				4000/KEY_NUMBER
//低功耗状态下看门狗唤醒频率
#define	SLEEP_RATE_SET0						0B00001111      // 1/4096
#define	SLEEP_RATE_SET1						0B00001111      // 1/4096
//次数，即每2s扫一次，那么就是 2000/128 = 15
#define	SLEEP_UPDATA_BASELINE_WAIT_NUMBER	16 
//{{PARAM_LOWPOWER
//低功耗按键有效阈值
#define SLEEP_KEY_ON_VALUE					0
//低功耗扫描组合数
#define SLEEP_SCAN_GROUP					    0

#define TOUCH_IO_MASK_A						0x0041
#define TOUCH_IO_MASK_B						0x00FF
#define TOUCH_IO_MASK_C						0x00FF
#define TOUCH_IO_MASK_D						0x00FF
#define	SLEEP_TK_01_0						0x0000
#define	SLEEP_TK_23_0						0x0000
#define	SLEEP_TK_01_1						0x0000
#define	SLEEP_TK_23_1						0x0000
#define	SLEEP_TK_01_2						0x0000
#define	SLEEP_TK_23_2						0x0000
#define	SLEEP_TK_01_3						0x0000
#define	SLEEP_TK_23_3						0x0000
#define	SLEEP_TK_01_4						0x0000
#define	SLEEP_TK_23_4						0x0000
#define	SLEEP_TK_01_5						0x0000
#define	SLEEP_TK_23_5						0x0000
#define	SLEEP_TK_01_6						0x0000
#define	SLEEP_TK_23_6						0x0000
#define	SLEEP_TK_01_7						0x0000
#define	SLEEP_TK_23_7						0x0000
#define	SLEEP_TK_01_8						0x0000
#define	SLEEP_TK_23_8						0x0000
#define	SLEEP_TK_01_9						0x0000
#define	SLEEP_TK_23_9						0x0000
//}}PARAM_LOWPOWER
#endif

////////频率微调定义///////////////////////////////////////////////////
#define	FREQ_CHARGER_L						0X80		//扫描频率
#define	FREQ_CHARGER_H						0X02		//扫描频率

/////////BANK 切换定义////////////////////////////////////////
#define	BANKSEL4_7							MSCON1 |= 0X02;   //间接地址为 0x200~0x3FF
#define	BANKSEL0_3							MSCON1 &= ~0X02; //间接地址为 0x000~0x1FF
#define	TSC_TKRSEL				 			0xFF
#ifdef TOUCH_CS
//{{PARAM_SCANTIMES
#define   FREQ_CHANGER_NUMBER_MIN             12		//每按键扫描的最小次数
//}}PARAM_SCANTIMES
#else 
#define FREQ_CHANGER_NUMBER_MIN   			3		//每按键扫描的最小次数
#endif

//{{SCAN_FREQ
#define SCAN_FREQ_PERIOD					8		//触摸PWM周期: 32-1M / 16-2M /8-4M
//}}SCAN_FREQ

//{{KEY_MAP
////////按键对应KEYIO映射表/////////////////////////////////////////////
const unsigned char ucKeyIndexMapArray[KEY_NUMBER]=
{
   KEY0_INDEX_MAP,
};
//}}KEY_MAP
#ifndef TOUCH_DEBUG
//{{KEY_ONOFF_ARRARY
const unsigned char ucActiveSensorDeltaArray[KEY_NUMBER]=
{
    KEY0_ON   
};


const unsigned char ucInActiveSensorDeltaArray[KEY_NUMBER]=
{
    KEY0_ON<KEY0_OFF?KEY0_ON:KEY0_OFF,   
};
//}}KEY_ONOFF_ARRARY
const unsigned char ucMULTIPLE 							= MULTIPLE<32?32:(MULTIPLE>255?255:MULTIPLE) ;
#endif
const unsigned char ucLOCAL_FILTER_SAMPLES 				= LOCAL_FILTER_SAMPLES<4?LOCAL_FILTER_SAMPLES:4;
const unsigned char ucLOCAL_FILTER 						= LOCAL_FILTER<ucLOCAL_FILTER_SAMPLES?LOCAL_FILTER:ucLOCAL_FILTER_SAMPLES;
const unsigned char ucKEY_NUMBER_MAX 					= KEY_NUMBER;
const unsigned char ucTSC_TKRSEL				 		= TSC_TKRSEL;
#ifdef TOUCH_CS
const unsigned char ucFREQ_CHANGER_NUMBER_MIN			= FREQ_CHANGER_NUMBER_MIN<4?4:FREQ_CHANGER_NUMBER_MIN;
#else
const unsigned char ucFREQ_CHANGER_NUMBER_MIN			= FREQ_CHANGER_NUMBER_MIN<3?3:FREQ_CHANGER_NUMBER_MIN;
#endif
const unsigned char ucSCAN_FREQ_PERIOD					= SCAN_FREQ_PERIOD;

#ifndef TOUCH_DEBUG	
const unsigned char ucBL_SLOW_DOWN_SPEED 				= BL_SLOW_DOWN_SPEED<127?BL_SLOW_DOWN_SPEED:127;
const unsigned char ucBL_SLOW_UP_SPEED 					= BL_SLOW_UP_SPEED<ucBL_SLOW_DOWN_SPEED ?BL_SLOW_UP_SPEED:ucBL_SLOW_DOWN_SPEED ;
const unsigned char ucBL_SLOW_DIFF_COEFF 				= BL_SLOW_DIFF_COEFF;
const unsigned char ucBL_CATCHUP_UP_SPEED 				= BL_CATCHUP_UP_SPEED<254?BL_CATCHUP_UP_SPEED:254;
const unsigned char ucBL_CATCHUP_DOWN_SPEED 			= BL_CATCHUP_DOWN_SPEED<254?BL_CATCHUP_DOWN_SPEED:254;
const unsigned char ucBL_CATCHUP_DIFF_COEFF 			= BL_CATCHUP_DIFF_COEFF;
const unsigned char ucMEANTIME_MAX_KEY_NUM 				= MEANTIME_MAX_KEY_NUM;

#ifdef TOUCH_CS
const unsigned char ucCS_FILTER_SAMPLES					= CS_FILTER_SAMPLES<8?CS_FILTER_SAMPLES:8;
const unsigned char ucCS_FILTER 						= CS_FILTER<ucCS_FILTER_SAMPLES?CS_FILTER:ucCS_FILTER_SAMPLES;
const unsigned char ucCS_ON_FACTOR 						= CS_ON_FACTOR;	
const unsigned char ucCS_OFF_FACTOR 					= CS_OFF_FACTOR;
const unsigned char ucRESONANCE_DATA_FILTER 			= RESONANCE_DATA_FILTER;
const unsigned int  uiRESONANCE_TIME 					= RESONANCE_TIME;
const unsigned char ucFREQ_CHARGER_L 					= FREQ_CHARGER_L;
const unsigned char ucFREQ_CHARGER_H 					= FREQ_CHARGER_H;
#endif

#ifdef _DEF_LOW_POWER
const unsigned char ucSLEEP_RATE_SET0 					= SLEEP_RATE_SET0;
const unsigned char ucSLEEP_RATE_SET1 					= SLEEP_RATE_SET1;
const unsigned int  uiSLEEP_MODE_WAIT_NUMBER 			= SLEEP_MODE_WAIT_NUMBER;
const unsigned char ucSLEEP_BL_UPDATA_SPEED 			= SLEEP_BL_UPDATA_SPEED;
const unsigned char ucSLEEP_UPDATA_BASELINE_WAIT_NUMBER = SLEEP_UPDATA_BASELINE_WAIT_NUMBER; 
const unsigned char ucSLEEP_KEY_ON_VALUE 				= SLEEP_KEY_ON_VALUE; 
const unsigned char ucSLEEP_SCAN_GROUP 					= SLEEP_SCAN_GROUP; 


const unsigned char ucTOUCH_IO_MASK_A 					= TOUCH_IO_MASK_A; 
const unsigned char ucTOUCH_IO_MASK_B 					= TOUCH_IO_MASK_B; 
const unsigned char ucTOUCH_IO_MASK_C 					= TOUCH_IO_MASK_C; 
const unsigned char ucTOUCH_IO_MASK_D 					= TOUCH_IO_MASK_D; 

const unsigned int uiSLEEP_KEY_GPIO_CONFIG[10][2] =
{
	SLEEP_TK_01_0,SLEEP_TK_23_0,
    SLEEP_TK_01_1,SLEEP_TK_23_1,
    SLEEP_TK_01_2,SLEEP_TK_23_2,
	SLEEP_TK_01_3,SLEEP_TK_23_3,
    SLEEP_TK_01_4,SLEEP_TK_23_4,
    SLEEP_TK_01_5,SLEEP_TK_23_5,
	SLEEP_TK_01_6,SLEEP_TK_23_6,
    SLEEP_TK_01_7,SLEEP_TK_23_7,
    SLEEP_TK_01_8,SLEEP_TK_23_8,
    SLEEP_TK_01_9,SLEEP_TK_23_9,        
};
//外部变量引用
extern volatile bit bSleepEnable;//休眠流程处理标志位

//低功耗功能函数定义
void TSC_SleepPrcoessing(void);//休眠状态下的按键检测处理流程
void TSC_Sleep(void);
////////低功耗定义///////////////////////////////////////////////////
#endif
#endif
extern volatile bit bTestSleepFlag;
///////////功能函数定义/////////////////////////////////////
void TSC_INITIAL(void);  //触摸按键配置初始化          
void TSC_Start(void); //按键扫描结果处理，每次只做一个按键的一次扫描处理
void TSC_Start_Test(void); //debug模式下的按键扫描
void TSC_Reset(void); //复位触摸. 长按保护可使用
void TSC_Deinit(void);	//关闭触摸相关配置
unsigned char TSC_DataProcessing(void);//所有按键数据处理状态: 1表示所有按键数据处理完成 0表示未处理按键数据
unsigned char TSC_GetCsKey(void);  //获取CS按键值
unsigned long TSC_GetLocalKey(void); //获取按键有效标志，每bit表示一个键，1为有按键按下，0为无按键按下
unsigned int TSC_GetDelta(unsigned char KeyNum); //获取变化量, >最大按键数KEY_NUMBER则获取最大值 
unsigned int TSC_GetPrevData(unsigned char KeyNum); //当前按键采集数据值
unsigned int TSC_GetBaseValue(unsigned char KeyNum);//当前按键采集基线值
#endif



///////////////////////////////////////////////////////
//CONST_ROM_TOTAL         12288
//CONST_RAM_TOTAL         336
//CONST_ROM_TOUCH         1549+3*KEY_NUMBER
//CONST_ROM_CS_TOUCH      1966+3*KEY_NUMBER    
//CONST_ROM_LP_TOUCH      2334+3*KEY_NUMBER
//CONST_ROM_CS_LPTOUCH    2793+3*KEY_NUMBER
//CONST_RAM_TOUCH         46+0*KEY_NUMBER
//CONST_RAM_CS_TOUCH      59+0*KEY_NUMBER
//CONST_RAM_LP_TOUCH      55+0*KEY_NUMBER
//CONST_RAM_CS_LPTOUCH    69+0*KEY_NUMBER
//CONST_TIMER_TOTAL       4
//CONST_TIMER_USED        2
//CONST_TIMER             T3/T1
