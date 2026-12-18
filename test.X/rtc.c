/*
 * File:   rtc.c
 * Author: 767208
 *
 * Created on 25 November 2026, 15:55
 */


/*
 * rtc.c
 * Communicates with the BU9873 real-time clock over I2C.
 * Handles RTC initialization, time/date reading and editing,
 * BCD conversion and the local time structure.
 */

#include <xc.h>
#include "rtc.h"
#include "i2c.h"

/* BU9873 7-bit address = 0x32 -> 8-bit Write = 0x64, Read = 0x65 */
#define RTC_ADDR_W 0x64
#define RTC_ADDR_R 0x65

/* BU9873 Register Map (shifted into upper nibble by << 4 during I2C transfer) */
#define BU9873_REG_SEC 0x00
#define BU9873_REG_MIN 0x01
#define BU9873_REG_HOUR 0x02
#define BU9873_REG_WEEK 0x03
#define BU9873_REG_DAY 0x04
#define BU9873_REG_MONTH 0x05
#define BU9873_REG_YEAR 0x06
#define BU9873_REG_CTRL1 0x0E
#define BU9873_REG_CTRL2 0x0F

// Local copy of RTC time and flag indicating successful initialization
static RTC_TIME rtc;
static unsigned char rtcReady = 0;

/* Convert decimal (0-99) to Binary-Coded Decimal (BCD) */
static unsigned char dec2bcd(unsigned char val)
{
    return (unsigned char)(((val / 10) << 4) | (val % 10)); // 25 becomes 0x25
}

/* Convert Binary-Coded Decimal (BCD) to decimal (0-99) */
static unsigned char bcd2dec(unsigned char val)
{
    return (unsigned char)(((val >> 4) * 10) + (val & 0x0F));
}

/* Write a single register on the BU9873 */
static void RTC_WriteRegister(unsigned char reg, unsigned char value)
{
    I2C_Start();
    I2C_Write(RTC_ADDR_W); // Address the clock for writing
    I2C_Write((unsigned char)(reg << 4)); // Register number goes in the upper nibble
    I2C_Write(value);
    I2C_Stop();
}

/* Read a single register from the BU9873 */
static unsigned char RTC_ReadRegister(unsigned char reg)
{
    unsigned char value;

    I2C_Start();
    I2C_Write(RTC_ADDR_W);
    I2C_Write((unsigned char)(reg << 4));
    I2C_RepeatedStart(); // Switch from writing register address to reading
    I2C_Write(RTC_ADDR_R);
    value = I2C_Read(0); // Read final byte with NACK
    I2C_Stop();

    return value;
}

void RTC_Init(void)
{
    unsigned char ctrl1, ctrl2, raw_hr;

    I2C_Init(); // Configure the shared I2C bus

    // Check that both I2C lines are HIGH before communication
    if (PORTCbits.RC3 == 0 || PORTCbits.RC4 == 0)
    {
        rtcReady = 0;
        return;
    }

    // Check whether the RTC acknowledges its I2C address
    I2C_Start();
    I2C_Write(RTC_ADDR_W);
    if (I2C_GetLastAck() != 0)
    {
        I2C_Stop();
        rtcReady = 0;
        return;
    }
    I2C_Stop();

    rtcReady = 1;

    // Read RTC control registers to check its operating state
    ctrl1 = RTC_ReadRegister(BU9873_REG_CTRL1);
    ctrl2 = RTC_ReadRegister(BU9873_REG_CTRL2);

    /* If PON flag is set OR chip was still in 12-hour mode (bit 5 == 0) */
    if ((ctrl2 & 0x10) || !(ctrl1 & 0x20))
    {
        RTC_WriteRegister(BU9873_REG_CTRL1, 0x20); /* Enable 24-hour mode */
        RTC_WriteRegister(BU9873_REG_CTRL2, 0x00); /* Clear PON flag */

        // Load a known time/date if the RTC needs initialization
        RTC_SetTime(17, 15, 0); /* Set valid 24h time */
        RTC_SetDate(26, 11, 26); /* Set valid date */
    }
    else
    {
        /* Even in 24h mode, ensure hour register isn't > 23 (e.g. leftover PM bit) */
        raw_hr = RTC_ReadRegister(BU9873_REG_HOUR);
        if (bcd2dec(raw_hr & 0x3F) > 23)
        {
            RTC_WriteRegister(BU9873_REG_HOUR, dec2bcd(17));
        }
    }
}

void RTC_SetTime(unsigned char hour, unsigned char minute, unsigned char second)
{
    if (!rtcReady) return;

    /* Clamp inputs to valid ranges */
    if (hour > 23) hour = 0;
    if (minute > 59) minute = 0;
    if (second > 59) second = 0;

    /* Ensure 24-hour mode remains enabled */
    RTC_WriteRegister(BU9873_REG_CTRL1, 0x20);

    /* Burst write registers 0x00 (Seconds) -> 0x02 (Hours) */
    I2C_Start();
    I2C_Write(RTC_ADDR_W);
    I2C_Write((unsigned char)(BU9873_REG_SEC << 4));
    I2C_Write(dec2bcd(second));
    I2C_Write(dec2bcd(minute));
    I2C_Write(dec2bcd(hour));
    I2C_Stop();

    /* Immediately update local struct so LCD reflects change without lag */
    rtc.second = second;
    rtc.minute = minute;
    rtc.hour = hour;
}

void RTC_SetDate(unsigned char day, unsigned char month, unsigned char year)
{
    if (!rtcReady) return;

    /* Clamp inputs to valid calendar ranges */
    if (day < 1 || day > 31) day = 1;
    if (month < 1 || month > 12) month = 1;
    if (year > 99) year = 26;

    /* Burst write registers 0x04 (Day) -> 0x06 (Year) */
    I2C_Start();
    I2C_Write(RTC_ADDR_W);
    I2C_Write((unsigned char)(BU9873_REG_DAY << 4));
    I2C_Write(dec2bcd(day));
    I2C_Write(dec2bcd(month));
    I2C_Write(dec2bcd(year));
    I2C_Stop();

    /* Immediately update local struct so LCD reflects change without lag */
    rtc.day = day;
    rtc.month = month;
    rtc.year = year;
}

void RTC_Task(void)
{
    static unsigned char divider = 0;
    unsigned char raw_sec, raw_min, raw_hr;
    unsigned char raw_wk, raw_day, raw_mon, raw_yr;

    if (!rtcReady) return;

    /* Read RTC roughly every ~200 ms so I2C doesn't run unnecessarily fast */
    divider++;
    if (divider < 25)
    {
        return;
    }
    divider = 0;

    /* Burst read all 7 time & date registers (0x00 through 0x06) */
    I2C_Start();
    I2C_Write(RTC_ADDR_W);
    I2C_Write((unsigned char)(BU9873_REG_SEC << 4));
    I2C_RepeatedStart();
    I2C_Write(RTC_ADDR_R);

    raw_sec = I2C_Read(1); /* 0x00: Seconds (ACK) */
    raw_min = I2C_Read(1); /* 0x01: Minutes (ACK) */
    raw_hr = I2C_Read(1); /* 0x02: Hours (ACK) */
    raw_wk = I2C_Read(1); /* 0x03: Weekday (ACK) */
    raw_day = I2C_Read(1); /* 0x04: Day (ACK) */
    raw_mon = I2C_Read(1); /* 0x05: Month (ACK) */
    raw_yr = I2C_Read(0); /* 0x06: Year (NACK final byte) */

    I2C_Stop();

    if (raw_sec == 0xEE)
    {
        return; /* Ignore if I2C read timed out */
    }

    /* Mask unused control bits and convert BCD to decimal */
    rtc.second = bcd2dec(raw_sec & 0x7F);
    rtc.minute = bcd2dec(raw_min & 0x7F);
    rtc.hour = bcd2dec(raw_hr & 0x3F);
    rtc.weekday = raw_wk & 0x07;
    rtc.day = bcd2dec(raw_day & 0x3F);
    rtc.month = bcd2dec(raw_mon & 0x1F);
    rtc.year = bcd2dec(raw_yr);
}

RTC_TIME *RTC_GetTime(void)
{
    return &rtc; // Return a pointer to the locally stored RTC values
}

unsigned char RTC_GetRawSeconds(void)
{
    if (!rtcReady) return 255;

    return rtc.second; // Return the last successfully stored seconds value
}
