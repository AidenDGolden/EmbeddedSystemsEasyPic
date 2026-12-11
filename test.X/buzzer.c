/*
 * File:   buzzer.c
 * Author: 767208
 *
 * Created on 01 December 2026, 17:30
 */


#include <xc.h>

#include "buzzer.h"
#include "rtc.h"
#include "settings.h"

static unsigned char buzzerActive = 0;
static unsigned char buzzerTone = 0;

static unsigned int durationMs;

static unsigned char divider = 0;

void Buzzer_Init(void)
{
    ANSELCbits.ANSC2 = 0;

    TRISCbits.TRISC2 = 0;

    LATCbits.LATC2 = 0;
}

void Buzzer_Start(unsigned char tone)
{
    buzzerTone = tone;

    buzzerActive = 1;

    divider = 0;

    durationMs = 2000;
}

void Buzzer_Stop(void)
{
    buzzerActive = 0;

    durationMs = 0;

    LATCbits.LATC2 = 0;
}

unsigned char Buzzer_IsPlaying(void)
{
    return buzzerActive;
}

void Buzzer_Task(void)
{
    if(!buzzerActive)
    {
        LATCbits.LATC2 = 0;
        return;
    }

    divider++;

    if(buzzerTone == 0)
    {
        if(divider >= 10)
        {
            divider = 0;

            LATCbits.LATC2 =
                !LATCbits.LATC2;
        }
    }
    else
    {
        if(divider >= 3)
        {
            divider = 0;

            LATCbits.LATC2 =
                !LATCbits.LATC2;
        }
    }

    if(durationMs > 0)
    {
        durationMs--;
    }
    else
    {
        Buzzer_Stop();
    }
}

void Alarm_Check(void)
{
    static unsigned char lastMinute = 255;

    RTC_TIME *t;

    t = RTC_GetTime();

    if(!settings.alarmEnabled)
    {
        return;
    }

    if(t->minute == lastMinute)
    {
        return;
    }

    lastMinute = t->minute;

    if(t->hour == settings.alarmHour)
    {
        if(t->minute == settings.alarmMinute)
        {
            Buzzer_Start(
                settings.alarmTone);
        }
    }
}
