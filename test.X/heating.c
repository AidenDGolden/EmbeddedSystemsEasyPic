/*
 * File:   heating.c
 * Author: 767208
 *
 * Created on 25 November 2026, 15:31
 */

/*
 * heating.c
 * Controls the heating indicator LED on RC0.
 * Uses RTC time, Day/Night temperature targets and
 * the heating window to decide when heating is enabled.
 */

#include <xc.h>

#include "heating.h"
#include "settings.h"
#include "rtc.h"

// Store the current heating state, active mode and target temperature
static unsigned char heatingOn = 0;
static unsigned char dayMode = 1;
static unsigned char withinWindow = 0;
static unsigned int targetTemp10 = 240;

/* -------------------------------------------------- */
/* Convert HH:MM to minutes since midnight */
/* -------------------------------------------------- */

static unsigned int TimeToMinutes(
    unsigned char hour,
    unsigned char minute)
{
    // Converting times into minutes makes comparisons easier
    return ((unsigned int)hour * 60U)
         + minute;
}

/* -------------------------------------------------- */
/* Heating Window Check */
/* -------------------------------------------------- */

unsigned char Heating_IsWithinWindow(void)
{
    RTC_TIME *t;

    unsigned int now;
    unsigned int start;
    unsigned int end;

    t = RTC_GetTime(); // Get the current time from the RTC module

    now =
        TimeToMinutes(
            t->hour,
            t->minute);

    // Convert the configured heating window into minutes
    start =
        TimeToMinutes(
            settings.windowStartHour,
            settings.windowStartMinute);

    end =
        TimeToMinutes(
            settings.windowEndHour,
            settings.windowEndMinute);

    if(start < end)
    {
        return (now >= start) && (now < end); // Normal window within one day
    }

    return (now >= start) || (now < end); // Window crosses midnight

    /* Window crosses midnight */

    return
        (now >= start)
        ||
        (now < end);
}

/* -------------------------------------------------- */
/* Day / Night Mode Check */
/* -------------------------------------------------- */

unsigned char Heating_IsDayMode(void)
{
    RTC_TIME *t;

    unsigned int now;
    unsigned int dayStart;
    unsigned int nightStart;

    t = RTC_GetTime();

    now =
        TimeToMinutes(
            t->hour,
            t->minute);

    // Convert Day and Night switching times into minutes
    dayStart =
        TimeToMinutes(
            settings.dayHour,
            settings.dayMinute);

    nightStart =
        TimeToMinutes(
            settings.nightHour,
            settings.nightMinute);

    if(dayStart < nightStart)
    {
        // Normal Day period, such as 07:00 to 22:00
        return
            (now >= dayStart)
            &&
            (now < nightStart);
    }

    // Handles a Day period that crosses midnight
    return
        (now >= dayStart)
        ||
        (now < nightStart);
}

/* -------------------------------------------------- */
/* Get Current Target Temperature */
/* -------------------------------------------------- */

unsigned int Heating_GetTargetTemp10(void)
{
    if(dayMode)
    {
        // Multiply by 10 to match the LM35 temperature format
        return
            (unsigned int)
            settings.dayTemp * 10U;
    }

    return
        (unsigned int)
        settings.nightTemp * 10U;
}

/* -------------------------------------------------- */

void Heating_Init(void)
{
    ANSELC = 0x00; // Configure PORTC analogue-capable pins as digital

    TRISCbits.TRISC0 = 0; // RC0 is the heating LED output

    LATCbits.LATC0 = 0; // Start with heating switched off
}

/* -------------------------------------------------- */

void Heating_Update(unsigned int currentTemp10)
{
    // Update the active mode, heating window and target
    dayMode =
        Heating_IsDayMode();

    withinWindow =
        Heating_IsWithinWindow();

    targetTemp10 =
        Heating_GetTargetTemp10();

    if(!settings.heatingEnabled) // Master switch from the menu
    {
        heatingOn = 0;
        LATCbits.LATC0 = 0;
        return;
    }

    if(!withinWindow) // Outside the heating window
    {
        heatingOn = 0;
        LATCbits.LATC0 = 0;
        return;
    }

    // Only turn heating on if the measured temperature is below target
    if(currentTemp10 < targetTemp10) // Colder than the target: heat
    {
        heatingOn = 1;
        LATCbits.LATC0 = 1;
    }
    else // Warm enough: stop heating
    {
        heatingOn = 0;
        LATCbits.LATC0 = 0;
    }
}

/* -------------------------------------------------- */

unsigned char Heating_IsOn(void)
{
    return heatingOn; // Return the current heating ON/OFF state
}
