# 1 "menu.c"
# 1 "<built-in>" 1
# 1 "<built-in>" 3
# 295 "<built-in>" 3
# 1 "<command line>" 1
# 1 "<built-in>" 2
# 1 "C:\\Program Files\\Microchip\\xc8\\v4.00\\pic\\include/language_support.h" 1 3
# 2 "<built-in>" 2
# 1 "menu.c" 2
# 14 "menu.c"
# 1 "./menu.h" 1





void Menu_Init(void);
void Menu_Task(unsigned int temperature10);
# 15 "menu.c" 2

# 1 "./lcd.h" 1





void LCD_Init(void);
void LCD_Clear(void);
void LCD_Goto(unsigned char row, unsigned char col);
void LCD_Char(char c);
void LCD_Print(const char *text);
void LCD_PrintTemperature(unsigned int temp10);
# 17 "menu.c" 2

# 1 "./buttons.h" 1




void Buttons_Init(void);
void Buttons_Task(void);

unsigned char Button_ModePressed(void);
unsigned char Button_AdjustPressed(void);
# 19 "menu.c" 2

# 1 "./settings.h" 1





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
# 7 "./settings.h" 2
# 21 "menu.c" 2

# 1 "./heating.h" 1





void Heating_Init(void);

void Heating_Update(unsigned int currentTemp10);

unsigned char Heating_IsOn(void);

unsigned char Heating_IsDayMode(void);

unsigned char Heating_IsWithinWindow(void);

unsigned int Heating_GetTargetTemp10(void);
# 23 "menu.c" 2

# 1 "./rtc.h" 1




typedef struct
{
    unsigned char second;
    unsigned char minute;
    unsigned char hour;
    unsigned char weekday;
    unsigned char day;
    unsigned char month;
    unsigned char year;
} RTC_TIME;

void RTC_Init(void);
void RTC_Task(void);

RTC_TIME *RTC_GetTime(void);
void RTC_SetTime(unsigned char hour, unsigned char minute, unsigned char second);
void RTC_SetDate(unsigned char day, unsigned char month, unsigned char year);

unsigned char RTC_GetRawSeconds(void);
# 25 "menu.c" 2

# 1 "./eeprom_cfg.h" 1





void EEPROM_LoadSettings(void);
void EEPROM_SaveSettings(void);
# 27 "menu.c" 2

static unsigned char currentScreen = 0;

void Menu_Init(void)

{

 LCD_Clear();

}

void Menu_Task(unsigned int temperature10)

{

 if(Button_ModePressed())

 {

 currentScreen++;

 if(currentScreen > 19)

 {

 currentScreen = 0;

 }

 LCD_Clear();

 }

 switch(currentScreen)

 {

 case 0:

 LCD_Goto(0,0);

 LCD_Print("Heating Ctrl");

 LCD_Goto(1,0);

 LCD_PrintTemperature(temperature10);

 break;

 case 1:

 if(Button_AdjustPressed())

 {

 settings.dayTemp++;

 if(settings.dayTemp > 30)

 {

 settings.dayTemp = 15;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Day Temp");

 LCD_Goto(1,0);

 LCD_Char((settings.dayTemp / 10) + '0');

 LCD_Char((settings.dayTemp % 10) + '0');

 LCD_Char('C');

 LCD_Print(" ");

 break;

 case 2:

 if(Button_AdjustPressed())

 {

 settings.nightTemp++;

 if(settings.nightTemp > 25)

 {

 settings.nightTemp = 10;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Night Temp");

 LCD_Goto(1,0);

 LCD_Char((settings.nightTemp / 10) + '0');

 LCD_Char((settings.nightTemp % 10) + '0');

 LCD_Char('C');

 LCD_Print(" ");

 break;

 case 3:

 if(Button_AdjustPressed())

 {

 settings.dayHour++;

 if(settings.dayHour > 23)

 {

 settings.dayHour = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Day Start");

 LCD_Goto(1,0);

 LCD_Char((settings.dayHour / 10) + '0');

 LCD_Char((settings.dayHour % 10) + '0');

 LCD_Char(':');

 LCD_Char((settings.dayMinute / 10) + '0');

 LCD_Char((settings.dayMinute % 10) + '0');

 LCD_Print(" ");

 break;

 case 4:

 if(Button_AdjustPressed())

 {

 settings.nightHour++;

 if(settings.nightHour > 23)

 {

 settings.nightHour = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Night Start");

 LCD_Goto(1,0);

 LCD_Char((settings.nightHour / 10) + '0');

 LCD_Char((settings.nightHour % 10) + '0');

 LCD_Char(':');

 LCD_Char((settings.nightMinute / 10) + '0');

 LCD_Char((settings.nightMinute % 10) + '0');

 LCD_Print(" ");

 break;

 case 5:

 LCD_Goto(0,0);

 if(Heating_IsDayMode())

 {

 LCD_Print("MODE: DAY ");

 }

 else

 {

 LCD_Print("MODE: NIGHT ");

 }

 LCD_Goto(1,0);

 if(!settings.heatingEnabled)

 {

 LCD_Print("DISABLED ");

 }

 else if(!Heating_IsWithinWindow())

 {

 LCD_Print("OUT WINDOW ");

 }

 else if(Heating_IsOn())

 {

 LCD_Print("HEAT ON ");

 }

 else

 {

 LCD_Print("HEAT OFF ");

 }

 break;

 case 6:

 LCD_Goto(0,0);

 LCD_Print("Current Time");

 LCD_Goto(1,0);

 LCD_Char((RTC_GetTime()->hour / 10) + '0');

 LCD_Char((RTC_GetTime()->hour % 10) + '0');

 LCD_Char(':');

 LCD_Char((RTC_GetTime()->minute / 10) + '0');

 LCD_Char((RTC_GetTime()->minute % 10) + '0');

 LCD_Print(" ");

 break;

 case 7:

 LCD_Goto(0,0);

 LCD_Print("Current Date");

 LCD_Goto(1,0);

 LCD_Char((RTC_GetTime()->day / 10) + '0');

 LCD_Char((RTC_GetTime()->day % 10) + '0');

 LCD_Char('/');

 LCD_Char((RTC_GetTime()->month / 10) + '0');

 LCD_Char((RTC_GetTime()->month % 10) + '0');

 LCD_Char('/');

 LCD_Char((RTC_GetTime()->year / 10) + '0');

 LCD_Char((RTC_GetTime()->year % 10) + '0');

 LCD_Print(" ");

 break;

 case 8:

 if(Button_AdjustPressed())

 {

 settings.windowStartHour++;

 if(settings.windowStartHour > 23)

 {

 settings.windowStartHour = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Win Start");

 LCD_Goto(1,0);

 LCD_Char(

 (settings.windowStartHour / 10)

 + '0');

 LCD_Char(

 (settings.windowStartHour % 10)

 + '0');

 LCD_Char(':');

 LCD_Char(

 (settings.windowStartMinute / 10)

 + '0');

 LCD_Char(

 (settings.windowStartMinute % 10)

 + '0');

 LCD_Print(" ");

 break;

 case 9:

 if(Button_AdjustPressed())

 {

 settings.windowEndHour++;

 if(settings.windowEndHour > 23)

 {

 settings.windowEndHour = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Win End");

 LCD_Goto(1,0);

 LCD_Char(

 (settings.windowEndHour / 10)

 + '0');

 LCD_Char(

 (settings.windowEndHour % 10)

 + '0');

 LCD_Char(':');

 LCD_Char(

 (settings.windowEndMinute / 10)

 + '0');

 LCD_Char(

 (settings.windowEndMinute % 10)

 + '0');

 LCD_Print(" ");

 break;

 case 10:

 if(Button_AdjustPressed())

 {

 settings.alarmHour++;

 if(settings.alarmHour > 23)

 {

 settings.alarmHour = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Alarm Hour");

 LCD_Goto(1,0);

 LCD_Char(

 (settings.alarmHour / 10)

 + '0');

 LCD_Char(

 (settings.alarmHour % 10)

 + '0');

 LCD_Print(" ");

 break;

 case 11:

 if(Button_AdjustPressed())

 {

 settings.alarmMinute++;

 if(settings.alarmMinute > 59)

 {

 settings.alarmMinute = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Alarm Minute");

 LCD_Goto(1,0);

 LCD_Char(

 (settings.alarmMinute / 10)

 + '0');

 LCD_Char(

 (settings.alarmMinute % 10)

 + '0');

 LCD_Print(" ");

 break;

 case 12:

 if(Button_AdjustPressed())

 {

 settings.heatingEnabled =

 !settings.heatingEnabled;

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Heating En");

 LCD_Goto(1,0);

 if(settings.heatingEnabled)

 {

 LCD_Print("ON ");

 }

 else

 {

 LCD_Print("OFF");

 }

 LCD_Print(" ");

 break;

 case 13:

 if(Button_AdjustPressed())

 {

 settings.alarmEnabled =

 !settings.alarmEnabled;

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Alarm En");

 LCD_Goto(1,0);

 if(settings.alarmEnabled)

 {

 LCD_Print("ON ");

 }

 else

 {

 LCD_Print("OFF");

 }

 LCD_Print(" ");

 break;



 case 14:

 if(Button_AdjustPressed())

 {

 settings.alarmTone++;

 if(settings.alarmTone > 1)

 {

 settings.alarmTone = 0;

 }

 EEPROM_SaveSettings();

 }

 LCD_Goto(0,0);

 LCD_Print("Alarm Tone");

 LCD_Goto(1,0);

 LCD_Print("Tone ");

 LCD_Char(

 settings.alarmTone + '0');

 LCD_Print(" ");

 break;



 case 15:

 if(Button_AdjustPressed())

 {

 RTC_TIME *t;

 t = RTC_GetTime();

 RTC_SetTime(

 (t->hour + 1) % 24,

 t->minute,

 t->second);

 }

 LCD_Goto(0,0);

 LCD_Print("Set RTC Hr");

 LCD_Goto(1,0);

 LCD_Char(

 (RTC_GetTime()->hour / 10)

 + '0');

 LCD_Char(

 (RTC_GetTime()->hour % 10)

 + '0');

 LCD_Print(" ");

 break;



 case 16:

 if(Button_AdjustPressed())

 {

 RTC_TIME *t;

 t = RTC_GetTime();

 RTC_SetTime(

 t->hour,

 (t->minute + 1) % 60,

 t->second);

 }

 LCD_Goto(0,0);

 LCD_Print("Set RTC Min");

 LCD_Goto(1,0);

 LCD_Char(

 (RTC_GetTime()->minute / 10)

 + '0');

 LCD_Char(

 (RTC_GetTime()->minute % 10)

 + '0');

 LCD_Print(" ");

 break;



 case 17:

 if(Button_AdjustPressed())

 {

 RTC_TIME *t;

 t = RTC_GetTime();

 RTC_SetDate(

 (t->day % 31) + 1,

 t->month,

 t->year);

 }

 LCD_Goto(0,0);

 LCD_Print("Set Day");

 LCD_Goto(1,0);

 LCD_Char(

 (RTC_GetTime()->day / 10)

 + '0');

 LCD_Char(

 (RTC_GetTime()->day % 10)

 + '0');

 LCD_Print(" ");

 break;



 case 18:

 if(Button_AdjustPressed())

 {

 RTC_TIME *t;

 unsigned char newMonth;

 t = RTC_GetTime();

 newMonth = t->month + 1;

 if(newMonth > 12)

 {

 newMonth = 1;

 }

 RTC_SetDate(

 t->day,

 newMonth,

 t->year);

 }

 LCD_Goto(0,0);

 LCD_Print("Set Month");

 LCD_Goto(1,0);

 LCD_Char(

 (RTC_GetTime()->month / 10)

 + '0');

 LCD_Char(

 (RTC_GetTime()->month % 10)

 + '0');

 LCD_Print(" ");

 break;

 case 19:

 if(Button_AdjustPressed())

 {

 RTC_TIME *t;

 t = RTC_GetTime();

 RTC_SetDate(

 t->day,

 t->month,

 (t->year + 1) % 100);

 }

 LCD_Goto(0,0);

 LCD_Print("Set Year");

 LCD_Goto(1,0);

 LCD_Char(

 (RTC_GetTime()->year / 10)

 + '0');

 LCD_Char(

 (RTC_GetTime()->year % 10)

 + '0');

 LCD_Print(" ");

 break;

 }

}
