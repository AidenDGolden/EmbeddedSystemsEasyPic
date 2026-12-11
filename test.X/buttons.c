/*
 * File:   buttons.c
 * Author: 767208
 *
 * Created on 25 November 2026, 14:47
 */


#include <xc.h>
#include "buttons.h"

static unsigned char modeEvent = 0;
static unsigned char adjustEvent = 0;

static unsigned char prevMode = 1;
static unsigned char prevAdjust = 1;

static unsigned char modeCount = 0;
static unsigned char adjustCount = 0;

void Buttons_Init(void)
{
    ANSELA = 0x00;
    TRISAbits.TRISA4 = 1;
    TRISAbits.TRISA5 = 1;
}

void Buttons_Task(void)
{
    unsigned char modeNow;
    unsigned char adjustNow;

    modeNow = PORTAbits.RA4;
    adjustNow = PORTAbits.RA5;

    if(modeNow == 0)
    {
        if(modeCount < 20)
        {
            modeCount++;
        }

        if(modeCount == 20 &&
           prevMode == 1)
        {
            modeEvent = 1;
            prevMode = 0;
        }
    }
    else
    {
        modeCount = 0;
        prevMode = 1;
    }

    if(adjustNow == 0)
    {
        if(adjustCount < 20)
        {
            adjustCount++;
        }

        if(adjustCount == 20 &&
           prevAdjust == 1)
        {
            adjustEvent = 1;
            prevAdjust = 0;
        }
    }
    else
    {
        adjustCount = 0;
        prevAdjust = 1;
    }
}

unsigned char Button_ModePressed(void)
{
    if (modeEvent)
    {
        modeEvent = 0;
        return 1;
    }

    return 0;
}

unsigned char Button_AdjustPressed(void)
{
    if (adjustEvent)
    {
        adjustEvent = 0;
        return 1;
    }

    return 0;
}
