/*
 * File:   buttons.c
 * Author: 767208
 *
 * Created on 25 November 2026, 14:47
 */

/*
 * buttons.c
 * Reads the MODE and ADJUST buttons on RA4 and RA5.
 * Debounces each input and generates one event per press,
 * preventing repeated menu actions while a button is held.
 */

#include <xc.h>
#include "buttons.h"

// Store button press events until the menu reads them
static unsigned char modeEvent = 0;
static unsigned char adjustEvent = 0;

// Prevent repeated events while a button is held down
static unsigned char prevMode = 1;
static unsigned char prevAdjust = 1;

// Count consecutive LOW readings to debounce each button
static unsigned char modeCount = 0;
static unsigned char adjustCount = 0;

void Buttons_Init(void)
{
    ANSELA = 0x00; // Make port A digital so the buttons can be read
    TRISAbits.TRISA4 = 1; // RA4 is an input (mode button)
    TRISAbits.TRISA5 = 1; // RA5 is an input (adjust button)
}


void Buttons_Task(void)
{
    unsigned char modeNow;
    unsigned char adjustNow;

    // Read both buttons (active LOW: 0 = pressed)
    modeNow = PORTAbits.RA4;
    adjustNow = PORTAbits.RA5;

    // Check the MODE button
    if(modeNow == 0)
    {
        if(modeCount < 20)
        {
            modeCount++;
        }

        // Accept one press after 20 consecutive LOW readings
        if(modeCount == 20 &&
           prevMode == 1)
        {
            modeEvent = 1;
            prevMode = 0; // Block further events until released
        }
    }
    else
    {
        modeCount = 0; // Reset counter when released
        prevMode = 1;
    }

    // Check the ADJUST button
    if(adjustNow == 0) // Button is being pressed (active low)
    {
        if(adjustCount < 20) // Count how long it has been held
        {
            adjustCount++;
        }

        if(adjustCount == 20 &&
           prevAdjust == 1)
        {
            adjustEvent = 1; // Held long enough: register one press
            prevAdjust = 0; // Block repeats until it is released
        }
    }
    else
    {
        adjustCount = 0; // Released: reset the counter
        prevAdjust = 1; // Allow the next press
    }
}

//Reset switch mode button after press
unsigned char Button_ModePressed(void)
{
    if (modeEvent)
    {
        modeEvent = 0; // Clear the event once it has been read
        return 1;
    }

    return 0;
}

//Reset adjust button after press
unsigned char Button_AdjustPressed(void)
{
    if (adjustEvent)
    {
        adjustEvent = 0; // Prevent the same press being processed twice
        return 1;
    }

    return 0;
}
