/*
 * File:   i2c.c
 * Author: 767208
 *
 * Created on 25 November 2026, 16:05
 */

/*
 * i2c.c
 * Configures the PIC's MSSP1 peripheral for I2C communication.
 * Provides START, STOP, read and write functions shared
 * by the RTC and external EEPROM modules.
 */

#include <xc.h>
#include "i2c.h"

// Stores the ACK/NACK result from the most recent transmitted byte
static unsigned char lastAck = 1;

static void I2C_Wait(void)
{
    // Wait until the MSSP module finishes its current I2C operation
    while ((SSP1CON2 & 0x1F) || SSP1STATbits.R_nW)
    {
    }
}

void I2C_Init(void)
{
    // Configure RC3 (SCL) and RC4 (SDA) for digital I2C operation
    ANSELCbits.ANSC3 = 0;
    ANSELCbits.ANSC4 = 0;

    // I2C lines are released HIGH using external pull-up resistors
    TRISCbits.TRISC3 = 1;
    TRISCbits.TRISC4 = 1;

    SSP1CON1 = 0x28; // Enable MSSP1 in I2C master mode
    SSP1CON2 = 0x00; // Clear I2C control/status bits
    SSP1STAT = 0x80; // Disable slew-rate control for standard-speed I2C

    /* 100kHz @ 8MHz */
    SSP1ADD = 19; // 8 MHz / (4 x (19 + 1)) = 100 kHz
}

void I2C_Start(void)
{
    I2C_Wait(); // Ensure the bus operation has finished

    SSP1CON2bits.SEN = 1; // Generate an I2C START condition

    while (SSP1CON2bits.SEN)
    {
    }
}

void I2C_RepeatedStart(void)
{
    I2C_Wait();

    SSP1CON2bits.RSEN = 1; // Generate START without first sending STOP

    while (SSP1CON2bits.RSEN)
    {
    }
}

void I2C_Stop(void)
{
    I2C_Wait();

    SSP1CON2bits.PEN = 1; // Generate an I2C STOP condition

    while (SSP1CON2bits.PEN)
    {
    }
}

void I2C_Write(unsigned char data)
{
    I2C_Wait();

    SSP1BUF = data; // Load the byte into the MSSP transmit buffer

    while (SSP1STATbits.BF)
    {
    }

    I2C_Wait();

    // ACKSTAT = 0 means the receiving device acknowledged the byte
    lastAck = SSP1CON2bits.ACKSTAT;
}

unsigned char I2C_Read(unsigned char ack)
{
    unsigned long timeout;
    unsigned char data;

    I2C_Wait();

    SSP1CON2bits.RCEN = 1; // Enable reception of one byte

    timeout = 0;

    while (!SSP1STATbits.BF)
    {
        timeout++;

        if (timeout > 50000UL)
        {
            return 0xEE; // Return an error value if reception takes too long
        }
    }

    data = SSP1BUF; // Read the received byte from the buffer

    I2C_Wait();

    if (ack)
    {
        SSP1CON2bits.ACKDT = 0; // Send ACK to request another byte
    }
    else
    {
        SSP1CON2bits.ACKDT = 1; // Send NACK after the final byte
    }

    SSP1CON2bits.ACKEN = 1; // Transmit the selected ACK/NACK

    while (SSP1CON2bits.ACKEN)
    {
    }

    return data;
}

unsigned char I2C_GetLastAck(void)
{
    return lastAck; // Return the result of the previous I2C write
}
