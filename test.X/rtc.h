
#ifndef RTC_H
#define RTC_H

typedef struct
{
    unsigned char second;  /* 0 - 59 */
    unsigned char minute;  /* 0 - 59 */
    unsigned char hour;    /* 0 - 23 (24-hour format) */
    unsigned char weekday; /* 0 - 6 */
    unsigned char day;     /* 1 - 31 */
    unsigned char month;   /* 1 - 12 */
    unsigned char year;    /* 0 - 99 (e.g. 26 = 2026) */
} RTC_TIME;

void RTC_Init(void);
void RTC_Task(void);

RTC_TIME *RTC_GetTime(void);
void RTC_SetTime(unsigned char hour, unsigned char minute, unsigned char second);
void RTC_SetDate(unsigned char day, unsigned char month, unsigned char year);

unsigned char RTC_GetRawSeconds(void);

#endif /* RTC_H */