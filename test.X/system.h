

#ifndef SYSTEM_H
#define SYSTEM_H

typedef struct
{
    /* Temperature Settings */
    unsigned char dayTemp;
    unsigned char nightTemp;

    /* Day / Night Changeover */
    unsigned char dayHour;
    unsigned char dayMinute;

    unsigned char nightHour;
    unsigned char nightMinute;

    /* Heating Window */
    unsigned char windowStartHour;
    unsigned char windowStartMinute;

    unsigned char windowEndHour;
    unsigned char windowEndMinute;

    /* Alarm Settings */
    unsigned char alarmHour;
    unsigned char alarmMinute;

    unsigned char alarmTone;

    /* Enable Flags */
    unsigned char heatingEnabled;
    unsigned char alarmEnabled;

} SYSTEM_SETTINGS;

extern SYSTEM_SETTINGS settings;

#endif