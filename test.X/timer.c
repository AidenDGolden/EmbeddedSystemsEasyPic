/*
 * File:   timer.c
 * Author: 767208
 *
 * Created on 30 November 2026, 17:35
 */


/*
 * timer.c
 * Configures Timer0 to generate regular interrupts.
 * The interrupt sets a flag used by the main loop to
 * update the buttons, seven-segment display and buzzer.
 */

#include <xc.h>

#include "timer.h"

// Flag shared between the interrupt and main loop
volatile unsigned char tick1ms = 0; // volatile because the ISR changes it

void __interrupt() timer_isr(void)
{
    if(INTCONbits.TMR0IF) // Did Timer 0 overflow?
    {
        INTCONbits.TMR0IF = 0; // Clear the interrupt flag

        TMR0H = 0xFE; // Reload so the next overflow is 500 counts away
        TMR0L = 0x0C;

        tick1ms = 1; // Tell the main loop a tick has happened
    }
}

void Timer_Init(void)
{
    T0CON = 0x08; // 16-bit Timer0, internal clock, no prescaler, initially off

    // Preload 0xFE0C gives 500 counts before overflow
    TMR0H = 0xFE;
    TMR0L = 0x0C;

    INTCONbits.TMR0IF = 0; // Clear any previous overflow flag
    INTCONbits.TMR0IE = 1; // Enable Timer0 overflow interrupt

    INTCONbits.GIE = 1; // Enable global interrupts

    T0CONbits.TMR0ON = 1; // Start Timer0
}
