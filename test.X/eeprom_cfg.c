/*
 * File:   eeprom_cfg.c
 * Author: 767208
 *
 * Created on 01 December 2026, 17:22
 */


#include <xc.h>

#define _XTAL_FREQ 8000000UL

#include "eeprom_cfg.h"
#include "i2c.h"
#include "settings.h"

#define EEPROM_ADDR_W 0xA0
#define EEPROM_ADDR_R 0xA1

#define EEPROM_SIGNATURE_ADDR 0x00
#define EEPROM_SIGNATURE      0x55

static void EEPROM_WriteByte(
    unsigned char address,
    unsigned char value)
{
    I2C_Start();

    I2C_Write(EEPROM_ADDR_W);

    I2C_Write(address);

    I2C_Write(value);

    I2C_Stop();

    __delay_ms(6);
}

static unsigned char EEPROM_ReadByte(
    unsigned char address)
{
    unsigned char value;

    I2C_Start();

    I2C_Write(EEPROM_ADDR_W);

    I2C_Write(address);

    I2C_RepeatedStart();

    I2C_Write(EEPROM_ADDR_R);

    value = I2C_Read(0);

    I2C_Stop();

    return value;
}

void EEPROM_SaveSettings(void)
{
    EEPROM_WriteByte(0x00, EEPROM_SIGNATURE);

    EEPROM_WriteByte(0x01, settings.dayTemp);
    EEPROM_WriteByte(0x02, settings.nightTemp);

    EEPROM_WriteByte(0x03, settings.dayHour);
    EEPROM_WriteByte(0x04, settings.dayMinute);

    EEPROM_WriteByte(0x05, settings.nightHour);
    EEPROM_WriteByte(0x06, settings.nightMinute);

    EEPROM_WriteByte(0x07, settings.windowStartHour);
    EEPROM_WriteByte(0x08, settings.windowStartMinute);

    EEPROM_WriteByte(0x09, settings.windowEndHour);
    EEPROM_WriteByte(0x0A, settings.windowEndMinute);

    EEPROM_WriteByte(0x0B, settings.alarmHour);
    EEPROM_WriteByte(0x0C, settings.alarmMinute);

    EEPROM_WriteByte(0x0D, settings.alarmTone);

    EEPROM_WriteByte(0x0E, settings.heatingEnabled);
    EEPROM_WriteByte(0x0F, settings.alarmEnabled);
}

void EEPROM_LoadSettings(void)
{
    if(EEPROM_ReadByte(0x00) != EEPROM_SIGNATURE)
    {
        return;
    }

    settings.dayTemp =
        EEPROM_ReadByte(0x01);

    settings.nightTemp =
        EEPROM_ReadByte(0x02);

    settings.dayHour =
        EEPROM_ReadByte(0x03);

    settings.dayMinute =
        EEPROM_ReadByte(0x04);

    settings.nightHour =
        EEPROM_ReadByte(0x05);

    settings.nightMinute =
        EEPROM_ReadByte(0x06);

    settings.windowStartHour =
        EEPROM_ReadByte(0x07);

    settings.windowStartMinute =
        EEPROM_ReadByte(0x08);

    settings.windowEndHour =
        EEPROM_ReadByte(0x09);

    settings.windowEndMinute =
        EEPROM_ReadByte(0x0A);

    settings.alarmHour =
        EEPROM_ReadByte(0x0B);

    settings.alarmMinute =
        EEPROM_ReadByte(0x0C);

    settings.alarmTone =
        EEPROM_ReadByte(0x0D);

    settings.heatingEnabled =
        EEPROM_ReadByte(0x0E);

    settings.alarmEnabled =
        EEPROM_ReadByte(0x0F);
}
