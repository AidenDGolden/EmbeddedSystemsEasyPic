/*
 * File:   lm35.c
 * Author: 767208
 *
 * Created on 23 November 2026, 14:59
 */


#include <xc.h>
#include "lm35.h"

void LM35_Init(void)
{
    OSCCONbits.SCS = 0;

    ANSELE = 0x02;
    TRISEbits.TRISE1 = 1;

    ADCON1 = 0x00;
    ADCON2 = 0xAD;
    ADCON0 = 0x19;
}

unsigned int LM35_ReadRaw(void)
{
    ADCON0bits.GO = 1;
    while (ADCON0bits.GO)
    {
    }

    return (((unsigned int)ADRESH << 8) | ADRESL);
}

unsigned int LM35_ReadCelsius10(void)
{
    unsigned int raw;

    raw = LM35_ReadRaw();
    return (unsigned int)(((unsigned long)raw * 5000UL) / 1024UL);
}


