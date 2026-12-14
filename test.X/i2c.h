
#ifndef I2C_H
#define I2C_H

void I2C_Init(void);
void I2C_Start(void);
void I2C_RepeatedStart(void);
void I2C_Stop(void);
void I2C_Write(unsigned char data);
unsigned char I2C_Read(unsigned char ack);
unsigned char I2C_GetLastAck(void);

#endif /* I2C_H */