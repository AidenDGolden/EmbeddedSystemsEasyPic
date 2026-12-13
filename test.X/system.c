/*
 * File:   system.c
 * Author: 767208
 *
 * Created on 01 December 2026, 17:09
 */

#include "system.h"

/* ======================================================================
 * PURPOSE
 *   Defines the global 'settings' structure with its default values
 *   (same content as settings.c). Used until the EEPROM overwrites them.
 * ====================================================================== */

SYSTEM_SETTINGS settings =
{
    /* Day Temperature */
    24,

    /* Night Temperature */
    18,

    /* Day Mode Starts */
    7,
    0,

    /* Night Mode Starts */
    22,
    0,

    /* Heating Window Start */
    6,
    30,

    /* Heating Window End */
    8,
    0,

    /* Alarm Time */
    7,
    0,

    /* Alarm Tone */
    0,

    /* Heating Enabled */
    1,

    /* Alarm Enabled */
    1
};
