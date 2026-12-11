 /*
 * File:   lcd.c
 * Author: 767208
 *
 * Created on 25 November 2026, 14:29
 */


#include <xc.h>
#define _XTAL_FREQ 8000000UL
#include "lcd.h"

#define LCD_DATA 0x0F
#define LCD_RS   0x10
#define LCD_E    0x20

static void LCD_Strobe(void)
{
    LATB |= LCD_E;
    __delay_us(2);
    LATB &= ~LCD_E;
    __delay_us(2);
}

static void LCD_Nibble(unsigned char n)
{
    LATB = (LATB & ~LCD_DATA) | (n & LCD_DATA);
    LCD_Strobe();
}

static void LCD_Send(unsigned char value, unsigned char rs)
{
    if (rs)
        LATB |= LCD_RS;
    else
        LATB &= ~LCD_RS;

    LCD_Nibble(value >> 4);
    LCD_Nibble(value);

    __delay_us(50);
}

static void LCD_Cmd(unsigned char cmd)
{
    LCD_Send(cmd, 0);
}

void LCD_Char(char c)
{
    LCD_Send((unsigned char)c, 1);
}

void LCD_Init(void)
{
    ANSELB = 0x00;
    TRISB = 0x00;
    LATB = 0x00;

    __delay_ms(50);

    LCD_Nibble(0x03);
    __delay_ms(5);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x02);
    __delay_us(150);

    LCD_Cmd(0x28); /* 4-bit, 2 lines */
    LCD_Cmd(0x0C); /* display on */
    LCD_Cmd(0x06); /* cursor increment */
    LCD_Cmd(0x01); /* clear */
    __delay_ms(2);
}

void LCD_Clear(void)
{
    LCD_Cmd(0x01);
    __delay_ms(2);
}

void LCD_Goto(unsigned char row, unsigned char col)
{
    unsigned char base;

    if (row == 0)
    {
        base = 0x00;
    }
    else
    {
        base = 0x40;
    }

    LCD_Cmd(0x80 | (base + col));
}

void LCD_Print(const char *text)
{
    while (*text)
    {
        LCD_Char(*text);
        text++;
    }
}

void LCD_PrintTemperature(unsigned int temp10)
{
    LCD_Print("Temp: ");
    LCD_Char((char)((temp10 / 100) + '0'));
    LCD_Char((char)(((temp10 / 10) % 10) + '0'));
    LCD_Char('.');
    LCD_Char((char)((temp10 % 10) + '0'));
    LCD_Char((char)223); /* degree symbol */
    LCD_Char('C');
    LCD_Print(" ");
}