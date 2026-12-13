/*
 * File:   settings.c
 * Author: 767208
 *
 * Created on 25 November 2026, 15:06
 */


#include "system.h"

/* ======================================================================
 * PURPOSE
 *   Defines the one global 'settings' structure and gives every field
 *   its DEFAULT value. These defaults are used on first power-up or
 *   whenever the EEPROM has no valid signature (see eeprom_cfg.c).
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
