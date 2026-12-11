/*
 * File:   newmain.c
 * Author: 767208
 *
 * Created on 09 October 2026, 10:39
 */


#include <xc.h>

#define _XTAL_FREQ 8000000UL

#pragma config FOSC = HSMP
#pragma config PLLCFG = OFF
#pragma config PRICLKEN = ON
#pragma config FCMEN = OFF
#pragma config IESO = OFF
#pragma config PWRTEN = OFF
#pragma config BOREN = OFF
#pragma config WDTEN = OFF
#pragma config PBADEN = OFF
#pragma config MCLRE = INTMCLR
#pragma config LVP = OFF

#include "lm35.h"
#include "sevenseg.h"
#include "lcd.h"
#include "buttons.h"
#include "menu.h"
#include "settings.h"
#include "heating.h"
#include "rtc.h"
#include "eeprom_cfg.h"
#include "buzzer.h"
#include "timer.h"

void main(void)
{
    unsigned int temperature10;
    unsigned char scans = 0;

    LM35_Init();
    SevenSeg_Init();
    LCD_Init();
    Buttons_Init();
    Heating_Init();
    RTC_Init();
    EEPROM_LoadSettings();
    Buzzer_Init();
    Timer_Init();
    Menu_Init();

    temperature10 = 0;

    while(1)
    {
        if(tick1ms)
        {
            tick1ms = 0;

            Buttons_Task();

            SevenSeg_Task();

            Buzzer_Task();
        }

        RTC_Task();

        Alarm_Check();

        scans++;

        if(scans >= 25)
        {
            scans = 0;

            temperature10 =
                LM35_ReadCelsius10();

            SevenSeg_SetValue(
                temperature10);

            Heating_Update(
                temperature10);
        }

        Menu_Task(
            temperature10);
    }
}
