/*
 * File:   lm35.c
 * Author: 767208
 *
 * Created on 23 November 2026, 14:59
 */

/*
 * lm35.c
 * Reads the LM35 temperature sensor through ADC channel AN6.
 * Converts the 10-bit ADC result into temperature measured
 * in tenths of a degree Celsius.
 */

#include <xc.h>
#include "lm35.h"

void LM35_Init(void)
{
    OSCCONbits.SCS = 0; // Use the primary oscillator (the crystal)

    ANSELE = 0x02; // RE1 is analogue
    TRISEbits.TRISE1 = 1; // RE1 is an input

    ADCON1 = 0x00; // Reference voltages are VDD and VSS
    ADCON2 = 0xAD; // Right justified result, 12 TAD acquisition time, Fosc/16 clock
    ADCON0 = 0x19; // Select channel AN6 and switch the ADC on
}

unsigned int LM35_ReadRaw(void)
{
    ADCON0bits.GO = 1; // Start an ADC conversion

    // Wait until the ADC finishes (GO bit clears automatically)
    while (ADCON0bits.GO)
    {
    }

    // Combine the high and low ADC result registers into one 10-bit value
    return (((unsigned int)ADRESH << 8) | ADRESL);
}

unsigned int LM35_ReadCelsius10(void)
{
    unsigned int raw;

    raw = LM35_ReadRaw(); // Start a conversion and wait for the 10 bit result

    // Counts to millivolts. At 10 mV per degree, millivolts equal tenths of a degree
    return (unsigned int)(((unsigned long)raw * 5000UL) / 1024UL);
}


