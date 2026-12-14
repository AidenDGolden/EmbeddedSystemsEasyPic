

#ifndef BUZZER_H
#define BUZZER_H

void Buzzer_Init(void);

void Buzzer_Start(unsigned char tone);

void Buzzer_Stop(void);

void Buzzer_Task(void);

void Alarm_Check(void);

unsigned char Buzzer_IsPlaying(void);

#endif