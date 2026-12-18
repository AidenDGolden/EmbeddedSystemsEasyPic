/*

 * File: menu.c

 * Author: 767208

 *

 * Created on 25 November 2026, 14:54

 */


/*
 * menu.c
 * Handles the 20-screen LCD menu using the MODE and ADJUST buttons.
 * Heating and alarm settings are saved to EEPROM, while RTC changes
 * are written directly to the real-time clock.
 */

#include "menu.h"

#include "lcd.h"

#include "buttons.h"

#include "settings.h"

#include "heating.h"

#include "rtc.h"

#include "eeprom_cfg.h"

// Keeps track of which menu screen is currently displayed
static unsigned char currentScreen = 0;

void Menu_Init(void)
{
    LCD_Clear(); // Start with a blank LCD
}

void Menu_Task(unsigned int temperature10)
{
    // MODE advances to the next screen
    if(Button_ModePressed())
    {
        currentScreen++;

        if(currentScreen > 19)
        {
            currentScreen = 0; // Return to the first screen
        }

        LCD_Clear();
    }

    // Each case represents one menu screen
    switch(currentScreen)
    {
        case 0:
            // Main screen displays the measured temperature
            LCD_Goto(0,0);
            LCD_Print("Heating Ctrl");

            LCD_Goto(1,0);
            LCD_PrintTemperature(temperature10);
            break;

        case 1:
            // Adjust Day temperature between 15 and 30 degrees
            if(Button_AdjustPressed())
            {
                settings.dayTemp++;

                if(settings.dayTemp > 30)
                {
                    settings.dayTemp = 15;
                }

                EEPROM_SaveSettings(); // Preserve updated setting
            }

            LCD_Goto(0,0);
            LCD_Print("Day Temp");

            LCD_Goto(1,0);
            LCD_Char((settings.dayTemp / 10) + '0');
            LCD_Char((settings.dayTemp % 10) + '0');
            LCD_Char('C');
            LCD_Print(" ");
            break;

        case 2:
            // Adjust Night temperature between 10 and 25 degrees
            if(Button_AdjustPressed())
            {
                settings.nightTemp++;

                if(settings.nightTemp > 25)
                {
                    settings.nightTemp = 10;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Night Temp");

            LCD_Goto(1,0);
            LCD_Char((settings.nightTemp / 10) + '0');
            LCD_Char((settings.nightTemp % 10) + '0');
            LCD_Char('C');
            LCD_Print(" ");
            break;

        case 3:
            // Change the hour when Day mode begins
            if(Button_AdjustPressed())
            {
                settings.dayHour++;

                if(settings.dayHour > 23)
                {
                    settings.dayHour = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Day Start");

            LCD_Goto(1,0);
            LCD_Char((settings.dayHour / 10) + '0');
            LCD_Char((settings.dayHour % 10) + '0');
            LCD_Char(':');
            LCD_Char((settings.dayMinute / 10) + '0');
            LCD_Char((settings.dayMinute % 10) + '0');
            LCD_Print(" ");
            break;

        case 4:
            // Change the hour when Night mode begins
            if(Button_AdjustPressed())
            {
                settings.nightHour++;

                if(settings.nightHour > 23)
                {
                    settings.nightHour = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Night Start");

            LCD_Goto(1,0);
            LCD_Char((settings.nightHour / 10) + '0');
            LCD_Char((settings.nightHour % 10) + '0');
            LCD_Char(':');
            LCD_Char((settings.nightMinute / 10) + '0');
            LCD_Char((settings.nightMinute % 10) + '0');
            LCD_Print(" ");
            break;

        case 5:
            // Display the active heating mode and output status
            LCD_Goto(0,0);

            if(Heating_IsDayMode())
            {
                LCD_Print("MODE: DAY ");
            }
            else
            {
                LCD_Print("MODE: NIGHT ");
            }

            LCD_Goto(1,0);

            if(!settings.heatingEnabled)
            {
                LCD_Print("DISABLED ");
            }
            else if(!Heating_IsWithinWindow())
            {
                LCD_Print("OUT WINDOW ");
            }
            else if(Heating_IsOn())
            {
                LCD_Print("HEAT ON ");
            }
            else
            {
                LCD_Print("HEAT OFF ");
            }
            break;

        case 6:
            // Display the current RTC hour and minute
            LCD_Goto(0,0);
            LCD_Print("Current Time");

            LCD_Goto(1,0);
            LCD_Char((RTC_GetTime()->hour / 10) + '0');
            LCD_Char((RTC_GetTime()->hour % 10) + '0');
            LCD_Char(':');
            LCD_Char((RTC_GetTime()->minute / 10) + '0');
            LCD_Char((RTC_GetTime()->minute % 10) + '0');
            LCD_Print(" ");
            break;

        case 7:
            // Display the current RTC date in DD/MM/YY format
            LCD_Goto(0,0);
            LCD_Print("Current Date");

            LCD_Goto(1,0);
            LCD_Char((RTC_GetTime()->day / 10) + '0');
            LCD_Char((RTC_GetTime()->day % 10) + '0');
            LCD_Char('/');
            LCD_Char((RTC_GetTime()->month / 10) + '0');
            LCD_Char((RTC_GetTime()->month % 10) + '0');
            LCD_Char('/');
            LCD_Char((RTC_GetTime()->year / 10) + '0');
            LCD_Char((RTC_GetTime()->year % 10) + '0');
            LCD_Print(" ");
            break;

        case 8:
            // Change the heating window start hour
            if(Button_AdjustPressed())
            {
                settings.windowStartHour++;

                if(settings.windowStartHour > 23)
                {
                    settings.windowStartHour = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Win Start");

            LCD_Goto(1,0);
            LCD_Char(
                (settings.windowStartHour / 10)
                + '0');

            LCD_Char(
                (settings.windowStartHour % 10)
                + '0');

            LCD_Char(':');

            LCD_Char(
                (settings.windowStartMinute / 10)
                + '0');

            LCD_Char(
                (settings.windowStartMinute % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 9:
            // Change the heating window end hour
            if(Button_AdjustPressed())
            {
                settings.windowEndHour++;

                if(settings.windowEndHour > 23)
                {
                    settings.windowEndHour = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Win End");

            LCD_Goto(1,0);
            LCD_Char(
                (settings.windowEndHour / 10)
                + '0');

            LCD_Char(
                (settings.windowEndHour % 10)
                + '0');

            LCD_Char(':');

            LCD_Char(
                (settings.windowEndMinute / 10)
                + '0');

            LCD_Char(
                (settings.windowEndMinute % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 10:
            // Adjust alarm hour from 0 to 23
            if(Button_AdjustPressed())
            {
                settings.alarmHour++;

                if(settings.alarmHour > 23)
                {
                    settings.alarmHour = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Alarm Hour");

            LCD_Goto(1,0);
            LCD_Char(
                (settings.alarmHour / 10)
                + '0');

            LCD_Char(
                (settings.alarmHour % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 11:
            // Adjust alarm minute from 0 to 59
            if(Button_AdjustPressed())
            {
                settings.alarmMinute++;

                if(settings.alarmMinute > 59)
                {
                    settings.alarmMinute = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Alarm Minute");

            LCD_Goto(1,0);
            LCD_Char(
                (settings.alarmMinute / 10)
                + '0');

            LCD_Char(
                (settings.alarmMinute % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 12:
            // Toggle heating enable/disable
            if(Button_AdjustPressed())
            {
                settings.heatingEnabled =
                    !settings.heatingEnabled;

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Heating En");

            LCD_Goto(1,0);

            if(settings.heatingEnabled)
            {
                LCD_Print("ON ");
            }
            else
            {
                LCD_Print("OFF");
            }

            LCD_Print(" ");
            break;

        case 13:
            // Toggle alarm enable/disable
            if(Button_AdjustPressed())
            {
                settings.alarmEnabled =
                    !settings.alarmEnabled;

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Alarm En");

            LCD_Goto(1,0);

            if(settings.alarmEnabled)
            {
                LCD_Print("ON ");
            }
            else
            {
                LCD_Print("OFF");
            }

            LCD_Print(" ");
            break;

        case 14:
            // Switch between the two available alarm tones
            if(Button_AdjustPressed())
            {
                settings.alarmTone++;

                if(settings.alarmTone > 1)
                {
                    settings.alarmTone = 0;
                }

                EEPROM_SaveSettings();
            }

            LCD_Goto(0,0);
            LCD_Print("Alarm Tone");

            LCD_Goto(1,0);
            LCD_Print("Tone ");

            LCD_Char(
                settings.alarmTone + '0');

            LCD_Print(" ");
            break;

        case 15:
            // Adjust RTC hour and wrap after 23
            if(Button_AdjustPressed())
            {
                RTC_TIME *t;

                t = RTC_GetTime();

                RTC_SetTime(
                    (t->hour + 1) % 24,
                    t->minute,
                    t->second);
            }

            LCD_Goto(0,0);
            LCD_Print("Set RTC Hr");

            LCD_Goto(1,0);
            LCD_Char(
                (RTC_GetTime()->hour / 10)
                + '0');

            LCD_Char(
                (RTC_GetTime()->hour % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 16:
            // Adjust RTC minute and wrap after 59
            if(Button_AdjustPressed())
            {
                RTC_TIME *t;

                t = RTC_GetTime();

                RTC_SetTime(
                    t->hour,
                    (t->minute + 1) % 60,
                    t->second);
            }

            LCD_Goto(0,0);
            LCD_Print("Set RTC Min");

            LCD_Goto(1,0);
            LCD_Char(
                (RTC_GetTime()->minute / 10)
                + '0');

            LCD_Char(
                (RTC_GetTime()->minute % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 17:
            // Adjust RTC day (1 to 31)
            if(Button_AdjustPressed())
            {
                RTC_TIME *t;

                t = RTC_GetTime();

                RTC_SetDate(
                    (t->day % 31) + 1,
                    t->month,
                    t->year);
            }

            LCD_Goto(0,0);
            LCD_Print("Set Day");

            LCD_Goto(1,0);
            LCD_Char(
                (RTC_GetTime()->day / 10)
                + '0');

            LCD_Char(
                (RTC_GetTime()->day % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 18:
            // Adjust RTC month (1 to 12)
            if(Button_AdjustPressed())
            {
                RTC_TIME *t;
                unsigned char newMonth;

                t = RTC_GetTime();

                newMonth = t->month + 1;

                if(newMonth > 12)
                {
                    newMonth = 1;
                }

                RTC_SetDate(
                    t->day,
                    newMonth,
                    t->year);
            }

            LCD_Goto(0,0);
            LCD_Print("Set Month");

            LCD_Goto(1,0);
            LCD_Char(
                (RTC_GetTime()->month / 10)
                + '0');

            LCD_Char(
                (RTC_GetTime()->month % 10)
                + '0');

            LCD_Print(" ");
            break;

        case 19:
            // Adjust RTC year (00 to 99)
            if(Button_AdjustPressed())
            {
                RTC_TIME *t;

                t = RTC_GetTime();

                RTC_SetDate(
                    t->day,
                    t->month,
                    (t->year + 1) % 100);
            }

            LCD_Goto(0,0);
            LCD_Print("Set Year");

            LCD_Goto(1,0);
            LCD_Char(
                (RTC_GetTime()->year / 10)
                + '0');

            LCD_Char(
                (RTC_GetTime()->year % 10)
                + '0');

            LCD_Print(" ");
            break;
    }
}
