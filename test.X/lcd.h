

#ifndef LCD_H
#define LCD_H

void LCD_Init(void);
void LCD_Clear(void);
void LCD_Goto(unsigned char row, unsigned char col);
void LCD_Char(char c);
void LCD_Print(const char *text);
void LCD_PrintTemperature(unsigned int temp10);

#endif /* LCD_H */