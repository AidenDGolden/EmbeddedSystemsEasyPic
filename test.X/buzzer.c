/*
 * File:   buzzer.c
 * Author: 767208
 *
 * Created on 01 December 2026, 17:30
 */

/*
 * buzzer.c
 * Controls the alarm buzzer using digital output RC2.
 * Generates two tones by toggling the output at different
 * rates and checks the RTC for the configured alarm time.
 */

#include "buzzer.h"
#include "rtc.h"
#include "settings.h"

// Tracks whether the buzzer is playing and which tone is selected
static unsigned char buzzerActive = 0;
static unsigned char buzzerTone = 0;

// Counts down how long the buzzer should remain active
static unsigned int durationMs;

// Controls how frequently RC2 toggles to generate different pitches
static unsigned char divider = 0;

void Buzzer_Init(void)
{
    ANSELCbits.ANSC2 = 0; // Configure RC2 as digital

    TRISCbits.TRISC2 = 0; // Set RC2 as an output

    LATCbits.LATC2 = 0; // Start with buzzer switched off
}

void Buzzer_Start(unsigned char tone)
{
    buzzerTone = tone; // Store the selected alarm tone

    buzzerActive = 1; // Enable buzzer operation

    divider = 0; // Reset the tone timing counter

    durationMs = 2000; // Buzzer runs for 2000 task calls
}

void Buzzer_Stop(void)
{
    buzzerActive = 0; // Disable buzzer operation

    durationMs = 0;

    LATCbits.LATC2 = 0; // Force output LOW to silence buzzer
}

unsigned char Buzzer_IsPlaying(void)
{
    return buzzerActive; // Return 1 if active, otherwise 0
}

void Buzzer_Task(void)
{
    if(!buzzerActive)
    {
        LATCbits.LATC2 = 0;
        return; // Nothing to do while buzzer is inactive
    }

    divider++; // Count task calls to control the tone frequency

    if(buzzerTone == 0)
    {
        if(divider >= 10) // Tone 0 toggles RC2 every 10 calls
        {
            divider = 0;

            LATCbits.LATC2 =
                !LATCbits.LATC2; // Toggle output to generate a square wave
        }
    }
    else
    {
        if(divider >= 3) // Tone 1 toggles faster, producing a higher pitch
        {
            divider = 0;

            LATCbits.LATC2 =
                !LATCbits.LATC2;
        }
    }

    if(durationMs > 0)
    {
        durationMs--; // Reduce remaining buzzer duration
    }
    else
    {
        Buzzer_Stop(); // Automatically stop when countdown finishes
    }
}

void Alarm_Check(void)
{
    static unsigned char lastMinute = 255;
    // Remembers the last checked minute to avoid repeated triggers

    RTC_TIME *t;

    t = RTC_GetTime(); // Get the latest time stored by the RTC module

    if(!settings.alarmEnabled)
    {
        return; // Do not trigger if the alarm is disabled
    }

    if(t->minute == lastMinute)
    {
        return; // Only check the alarm when the minute changes
    }

    lastMinute = t->minute;

    // Trigger the alarm when the RTC matches the configured time
    if(t->hour == settings.alarmHour)
    {
        if(t->minute == settings.alarmMinute)
        {
            Buzzer_Start(
                settings.alarmTone);
        }
    }
}
