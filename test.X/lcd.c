 /*
 * File:   lcd.c
 * Author: 767208
 *
 * Created on 25 November 2026, 14:29
 */

/*
 * lcd.c
 * Controls the 16x2 LCD using a four-bit interface on PORTB.
 * Sends commands and characters, positions the cursor
 * and displays temperature values.
 */

#include <xc.h>
#define _XTAL_FREQ 8000000UL
#include "lcd.h"

// Bit masks for the LCD data lines and control pins on PORTB
#define LCD_DATA 0x0F
#define LCD_RS 0x10
#define LCD_E 0x20

static void LCD_Strobe(void)
{
    LATB |= LCD_E; // Raise E so the LCD reads the data lines
    __delay_us(2);
    LATB &= ~LCD_E; // Lower E to finish the transfer
    __delay_us(2);
}

static void LCD_Nibble(unsigned char n)
{
    // Update RB0-RB3 without changing the LCD control pins
    LATB = (LATB & ~LCD_DATA) | (n & LCD_DATA);
    LCD_Strobe();
}

static void LCD_Send(unsigned char value, unsigned char rs)
{
    // RS = 0 for commands, RS = 1 for characters
    if (rs)
        LATB |= LCD_RS;
    else
        LATB &= ~LCD_RS;

    // Send the upper four bits first, followed by the lower four
    LCD_Nibble(value >> 4);
    LCD_Nibble(value);

    __delay_us(50); // Allow the LCD to process the instruction
}

static void LCD_Cmd(unsigned char cmd)
{
    LCD_Send(cmd, 0); // Send an LCD command
}

void LCD_Char(char c)
{
    LCD_Send((unsigned char)c, 1); // Display a single character
}

void LCD_Init(void)
{
    ANSELB = 0x00; // Port B digital
    TRISB = 0x00; // Port B all outputs
    LATB = 0x00; // Start with all lines low

    __delay_ms(50); // Wait for the LCD to power up

    // Wake up sequence required by the LCD controller to enter 4 bit mode
    LCD_Nibble(0x03);
    __delay_ms(5);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x02); // Switch to 4 bit mode
    __delay_us(150);

    LCD_Cmd(0x28); // 4 bit, 2 lines
    LCD_Cmd(0x0C); // Display on, cursor off
    LCD_Cmd(0x06); // Cursor moves right after each character
    LCD_Cmd(0x01); // Clear the display
    __delay_ms(2); // Clear needs extra time
}

void LCD_Clear(void)
{
    LCD_Cmd(0x01);
    __delay_ms(2); // Clearing takes longer than normal commands
}

void LCD_Goto(unsigned char row, unsigned char col)
{
    unsigned char base;

    // LCD rows begin at different display memory addresses
    if (row == 0)
    {
        base = 0x00;
    }
    else
    {
        base = 0x40;
    }

    LCD_Cmd(0x80 | (base + col)); // Move cursor to selected position
}

void LCD_Print(const char *text)
{
    // Print characters until the string terminator '\0'
    while (*text)
    {
        LCD_Char(*text);
        text++;
    }
}

void LCD_PrintTemperature(unsigned int temp10)
{
    LCD_Print("Temp: ");
    LCD_Char((char)((temp10 / 100) + '0')); // 245 / 100 = 2, tens digit
    LCD_Char((char)(((temp10 / 10) % 10) + '0')); // 245 / 10 = 24, % 10 = 4, units digit
    LCD_Char('.');
    LCD_Char((char)((temp10 % 10) + '0')); // 245 % 10 = 5, tenths digit
    LCD_Char((char)223); // Degree symbol in the LCD character set
    LCD_Char('C');
    LCD_Print(" "); // Overwrite any leftover character
}
