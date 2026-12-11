/*
 * File:   timer.c
 * Author: 767208
 *
 * Created on 30 November 2026, 17:35
 */


#include <xc.h>

#include "timer.h"

volatile unsigned char tick1ms = 0;

void __interrupt() timer_isr(void)
{
    if(INTCONbits.TMR0IF)
    {
        INTCONbits.TMR0IF = 0;

        TMR0H = 0xFE;
        TMR0L = 0x0C;

        tick1ms = 1;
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
