

#ifndef HEATING_H
#define HEATING_H

void Heating_Init(void);

void Heating_Update(unsigned int currentTemp10);

unsigned char Heating_IsOn(void);

unsigned char Heating_IsDayMode(void);

unsigned char Heating_IsWithinWindow(void);

unsigned int Heating_GetTargetTemp10(void);

#endif