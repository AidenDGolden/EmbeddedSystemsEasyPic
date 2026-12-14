# 1 "settings.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 295 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "C:\\Program Files\\Microchip\\xc8\\v4.00\\pic\\include/language_support.h" 1 3
# 2 "<built-in>" 2
# 1 "settings.c" 2








# 1 "./system.h" 1





typedef struct
{

    unsigned char dayTemp;
    unsigned char nightTemp;


    unsigned char dayHour;
    unsigned char dayMinute;

    unsigned char nightHour;
    unsigned char nightMinute;


    unsigned char windowStartHour;
    unsigned char windowStartMinute;

    unsigned char windowEndHour;
    unsigned char windowEndMinute;


    unsigned char alarmHour;
    unsigned char alarmMinute;

    unsigned char alarmTone;


    unsigned char heatingEnabled;
    unsigned char alarmEnabled;

} SYSTEM_SETTINGS;

extern SYSTEM_SETTINGS settings;
# 10 "settings.c" 2

SYSTEM_SETTINGS settings =
{

    24,


    18,


    7,
    0,


    22,
    0,


    6,
    30,


    8,
    0,


    7,
    0,


    0,


    1,


    1
};
