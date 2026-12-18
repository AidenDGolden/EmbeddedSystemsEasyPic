/*
 * File:   newmain.c
 * Author: 767208
 *
 * Created on 09 October 2026, 10:39
 */


/*
 * newmain.c
 * Main entry point for the heating controller.
 * Configures the PIC, initializes each module and runs the
 * main loop for temperature, heating, displays and alarm tasks.
 */

#include <xc.h>

#define _XTAL_FREQ 8000000UL

// Configure the PIC to use the external 8 MHz crystal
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

    // Initialize hardware and software modules before enabling Timer0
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

    // Main loop runs continuously without an operating system
    while(1)
    {
        if(tick1ms) // Set by the timer interrupt
        {
            tick1ms = 0; // Clear it so we only run once per tick

            Buttons_Task(); // Debounce the two buttons
            SevenSeg_Task(); // Light the next digit of the display
            Buzzer_Task(); // Toggle the buzzer pin if sounding
        }

        RTC_Task(); // Reads the clock (internally only every 25th call)
        Alarm_Check(); // Starts the buzzer when the alarm time is reached

        scans++;
        if(scans >= 25) // Every 25th pass of the loop
        {
            scans = 0;

            temperature10 = LM35_ReadCelsius10(); // Read the temperature (tenths of a degree)
            SevenSeg_SetValue(temperature10); // Update the seven segment display
            Heating_Update(temperature10); // Decide whether the heater is on
        }

        Menu_Task(temperature10); // Draw the current LCD screen and handle button presses
    }
}
