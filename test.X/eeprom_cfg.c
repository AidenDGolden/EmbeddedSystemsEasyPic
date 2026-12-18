/*
 * File:   eeprom_cfg.c
 * Author: 767208
 *
 * Created on 01 December 2026, 17:22
 */

/*
 * eeprom_cfg.c
 * Saves and restores heating and alarm settings using
 * the external I2C EEPROM. A signature byte is used
 * to identify previously stored settings.
 */

#include <xc.h>

#define _XTAL_FREQ 8000000UL // 8 MHz oscillator used for XC8 delays

#include "eeprom_cfg.h"
#include "i2c.h"
#include "settings.h"

// EEPROM I2C device addresses for writing and reading
#define EEPROM_ADDR_W 0xA0
#define EEPROM_ADDR_R 0xA1

// Signature identifies whether settings have previously been saved
#define EEPROM_SIGNATURE_ADDR 0x00
#define EEPROM_SIGNATURE 0x55

static void EEPROM_WriteByte(
    unsigned char address,
    unsigned char value)
{
    I2C_Start(); // Begin I2C communication

    I2C_Write(EEPROM_ADDR_W); // Select EEPROM for writing

    I2C_Write(address); // Select memory location

    I2C_Write(value); // Send the value to store

    I2C_Stop(); // Finish I2C transaction

    __delay_ms(6); // Allow EEPROM to complete its internal write cycle
}

static unsigned char EEPROM_ReadByte(
    unsigned char address)
{
    unsigned char value;

    I2C_Start();

    I2C_Write(EEPROM_ADDR_W); // Select EEPROM to send memory address

    I2C_Write(address); // Choose which byte to read

    I2C_RepeatedStart(); // Switch from writing address to reading data

    I2C_Write(EEPROM_ADDR_R); // Select EEPROM for reading

    value = I2C_Read(0); // Read one byte and send NACK

    I2C_Stop();

    return value; // Return the stored value
}

void EEPROM_SaveSettings(void)
{
    // Write signature so the program knows settings exist
    EEPROM_WriteByte(0x00, EEPROM_SIGNATURE);

    // Save Day and Night temperature targets
    EEPROM_WriteByte(0x01, settings.dayTemp);
    EEPROM_WriteByte(0x02, settings.nightTemp);

    // Save Day mode start time
    EEPROM_WriteByte(0x03, settings.dayHour);
    EEPROM_WriteByte(0x04, settings.dayMinute);

    // Save Night mode start time
    EEPROM_WriteByte(0x05, settings.nightHour);
    EEPROM_WriteByte(0x06, settings.nightMinute);

    // Save the permitted heating window start
    EEPROM_WriteByte(0x07, settings.windowStartHour);
    EEPROM_WriteByte(0x08, settings.windowStartMinute);

    // Save the permitted heating window end
    EEPROM_WriteByte(0x09, settings.windowEndHour);
    EEPROM_WriteByte(0x0A, settings.windowEndMinute);

    // Save the configured alarm time
    EEPROM_WriteByte(0x0B, settings.alarmHour);
    EEPROM_WriteByte(0x0C, settings.alarmMinute);

    EEPROM_WriteByte(0x0D, settings.alarmTone); // Save selected tone

    // Save whether heating and alarm are enabled
    EEPROM_WriteByte(0x0E, settings.heatingEnabled);
    EEPROM_WriteByte(0x0F, settings.alarmEnabled);
}

void EEPROM_LoadSettings(void)
{
    // If signature is missing, keep the default settings
    if(EEPROM_ReadByte(0x00) != EEPROM_SIGNATURE)
    {
        return;
    }

    // Restore saved temperature targets
    settings.dayTemp =
        EEPROM_ReadByte(0x01);

    settings.nightTemp =
        EEPROM_ReadByte(0x02);

    // Restore Day mode start time
    settings.dayHour =
        EEPROM_ReadByte(0x03);

    settings.dayMinute =
        EEPROM_ReadByte(0x04);

    // Restore Night mode start time
    settings.nightHour =
        EEPROM_ReadByte(0x05);

    settings.nightMinute =
        EEPROM_ReadByte(0x06);

    // Restore heating window start
    settings.windowStartHour =
        EEPROM_ReadByte(0x07);

    settings.windowStartMinute =
        EEPROM_ReadByte(0x08);

    // Restore heating window end
    settings.windowEndHour =
        EEPROM_ReadByte(0x09);

    settings.windowEndMinute =
        EEPROM_ReadByte(0x0A);

    // Restore alarm time and tone
    settings.alarmHour =
        EEPROM_ReadByte(0x0B);

    settings.alarmMinute =
        EEPROM_ReadByte(0x0C);

    settings.alarmTone =
        EEPROM_ReadByte(0x0D);

    // Restore enable/disable settings
    settings.heatingEnabled =
        EEPROM_ReadByte(0x0E);

    settings.alarmEnabled =
        EEPROM_ReadByte(0x0F);
}
