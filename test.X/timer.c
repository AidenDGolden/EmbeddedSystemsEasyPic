/*
 * File:   timer.c
 * Author: 767208
 *
 * Created on 30 November 2026, 17:35
 */


#include <xc.h>

#include "timer.h"

volatile unsigned char tick1ms = 0;       // volatile because the ISR changes it

void __interrupt() timer_isr(void)
{
    if(INTCONbits.TMR0IF)                 // Did Timer 0 overflow?
    {
        INTCONbits.TMR0IF = 0;            // Clear the interrupt flag

        TMR0H = 0xFE;                     // Reload so the next overflow is 500 counts away
        TMR0L = 0x0C;

        tick1ms = 1;                      // Tell the main loop a tick has happened
    }
}

void Timer_Init(void)
{
    T0CON = 0x08;

    TMR0H = 0xFE;
    TMR0L = 0x0C;

    INTCONbits.TMR0IF = 0;
    INTCONbits.TMR0IE = 1;

    INTCONbits.GIE = 1;

    T0CONbits.TMR0ON = 1;
}
