/*
 * File:   sevenseg.c
 * Author: 767208
 *
 * Created on 23 November 2026, 15:00
 */


/*
 * sevenseg.c
 * Controls the four-digit seven-segment temperature display.
 * PORTD controls the segments, while RA0-RA3 select each digit.
 * The digits are refreshed individually using multiplexing.
 */

#include <xc.h>
#include "sevenseg.h"

#define _XTAL_FREQ 8000000UL

// Segment patterns for displaying numbers 0-9
// Each bit controls a segment, with bit 7 used for the decimal point
const unsigned char seg_code[10] =
{
    0x3F, // 0
    0x06, // 1
    0x5B, // 2
    0x4F, // 3
    0x66, // 4
    0x6D, // 5
    0x7D, // 6
    0x07, // 7
    0x7F, // 8
    0x6F // 9
};

// Selects which of the four digits is currently illuminated
const unsigned char digit_select[4] =
{
    8, // RA3
    4, // RA2
    2, // RA1
    1 // RA0
};

// Stores the temperature value currently being displayed
static unsigned int displayValue = 0;

void SevenSeg_Init(void)
{
    ANSELA = 0x00; // Port A digital
    ANSELD = 0x00; // Port D digital

    TRISA &= 0xF0; // RA0 to RA3 are outputs (digit select), RA4 and RA5 untouched
    TRISD = 0x00; // All of port D is output (segments)

    LATA &= 0xF0; // All digits off
    LATD = 0x00; // All segments off
}

void SevenSeg_SetValue(unsigned int value)
{
    if (value > 9999) // Clamp to the largest value four digits can show
    {
        value = 9999;
    }

    displayValue = value; // Store value for the next display refresh
}

void SevenSeg_Task(void)
{
    static unsigned char position = 0; // Which digit is lit this call (0 to 3)
    unsigned char digits[4];

    // Split the value into four digits, for example 245 becomes 0, 2, 4, 5
    digits[0] = (displayValue / 1000) % 10;
    digits[1] = (displayValue / 100) % 10;
    digits[2] = (displayValue / 10) % 10;
    digits[3] = displayValue % 10;

    LATA &= 0xF0; // Turn all digits off first to stop ghosting

    LATD = seg_code[digits[position]]; // Load the segments for this digit

    if(position == 2)
    {
        LATD |= 0x80; // Decimal point after the third digit
    }

    if(position == 0 && digits[0] == 0)
    {
        LATD = 0x00; // Blank a leading zero in the first digit
    }

    LATA = digit_select[position]; // Turn on the chosen digit

    position++; // Next digit on the next call
    if(position >= 4)
    {
        position = 0; // Wrap back to the first digit
    }
}

