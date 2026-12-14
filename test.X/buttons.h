
#ifndef BUTTONS_H
#define BUTTONS_H

void Buttons_Init(void);
void Buttons_Task(void);

unsigned char Button_ModePressed(void);
unsigned char Button_AdjustPressed(void);

#endif /* BUTTONS_H */