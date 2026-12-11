/*
 * File:   sevenseg.c
 * Author: 767208
 *
 * Created on 23 November 2026, 15:00
 */


#include <xc.h>
#include "sevenseg.h"

#define _XTAL_FREQ 8000000UL

const unsigned char seg_code[10] =
{
    0x3F,
    0x06,
    0x5B,
    0x4F,
    0x66,
    0x6D,
    0x7D,
    0x07,
    0x7F,
    0x6F
};

const unsigned char digit_select[4] =
{
    8,
    4,
    2,
    1
};

static unsigned int displayValue = 0;

void SevenSeg_Init(void)
{
    ANSELA = 0x00;
    ANSELD = 0x00;

    TRISA &= 0xF0;
    TRISD = 0x00;

    LATA &= 0xF0;
    LATD = 0x00;
}

void SevenSeg_SetValue(unsigned int value)
{
    if (value > 9999)
    {
        value = 9999;
    }

    displayValue = value;
}

void SevenSeg_Task(void)
{
    static unsigned char position = 0;

    unsigned char digits[4];

    digits[0] =
        (displayValue / 1000) % 10;

    digits[1] =
        (displayValue / 100) % 10;

    digits[2] =
        (displayValue / 10) % 10;

    digits[3] =
        displayValue % 10;

    LATA &= 0xF0;

    LATD =
        seg_code[digits[position]];

    if(position == 2)
    {
        LATD |= 0x80;
    }

    if(position == 0 &&
       digits[0] == 0)
    {
        LATD = 0x00;
    }

    LATA = digit_select[position];

    position++;

    if(position >= 4)
    {
        position = 0;
    }
}

