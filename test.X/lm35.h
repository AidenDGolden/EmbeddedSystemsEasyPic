

#ifndef LM35_H
#define LM35_H

void LM35_Init(void);
unsigned int LM35_ReadRaw(void);
unsigned int LM35_ReadCelsius10(void);

#endif /* LM35_H */