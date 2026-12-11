/*
 * File:   i2c.c
 * Author: 767208
 *
 * Created on 25 November 2026, 16:05
 */


#include <xc.h>
#include "i2c.h"

static unsigned char lastAck = 1;

static void I2C_Wait(void)
{
    while ((SSP1CON2 & 0x1F) || SSP1STATbits.R_nW)
    {
    }
}

void I2C_Init(void)
{
    ANSELCbits.ANSC3 = 0;
    ANSELCbits.ANSC4 = 0;

    TRISCbits.TRISC3 = 1;
    TRISCbits.TRISC4 = 1;

    SSP1CON1 = 0x28;
    SSP1CON2 = 0x00;
    SSP1STAT = 0x80;

    /* 100kHz @ 8MHz */
    SSP1ADD = 19;
}

void I2C_Start(void)
{
    I2C_Wait();
    SSP1CON2bits.SEN = 1;
    while (SSP1CON2bits.SEN)
    {
    }
}

void I2C_RepeatedStart(void)
{
    I2C_Wait();
    SSP1CON2bits.RSEN = 1;
    while (SSP1CON2bits.RSEN)
    {
    }
}

void I2C_Stop(void)
{
    I2C_Wait();
    SSP1CON2bits.PEN = 1;
    while (SSP1CON2bits.PEN)
    {
    }
}

void I2C_Write(unsigned char data)
{
    I2C_Wait();
    SSP1BUF = data;
    while (SSP1STATbits.BF)
    {
    }
    I2C_Wait();
    lastAck = SSP1CON2bits.ACKSTAT;
}

unsigned char I2C_Read(unsigned char ack)
{
    unsigned long timeout;
    unsigned char data;

    I2C_Wait();
    SSP1CON2bits.RCEN = 1;

    timeout = 0;
    while (!SSP1STATbits.BF)
    {
        timeout++;
        if (timeout > 50000UL)
        {
            return 0xEE;
        }
    }

    data = SSP1BUF;

    I2C_Wait();
    if (ack)
    {
        SSP1CON2bits.ACKDT = 0;
    }
    else
    {
        SSP1CON2bits.ACKDT = 1;
    }

    SSP1CON2bits.ACKEN = 1;
    while (SSP1CON2bits.ACKEN)
    {
    }

    return data;
}

unsigned char I2C_GetLastAck(void)
{
    return lastAck;
}
