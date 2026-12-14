# EmbeddedSystemsEasyPic

A programmable heating controller built on a Mikroe EasyPIC v7a board with a PIC18F45K22. It reads the room temperature from an LM35 sensor and shows it permanently on a four digit seven segment display. Settings are shown and changed on a 16x2 LCD using two buttons. A real time clock drives separate day and night target temperatures, a heating window and a daily alarm, and all settings are stored in an external I2C EEPROM so they survive a power cut. Heating is simulated by an LED on RC0.

## Contents

1. [Hardware](#hardware)
2. [Project structure](#project-structure)
3. [Pin map](#pin-map)
4. [How the program runs](#how-the-program-runs)
5. [Configuration bits](#configuration-bits-newmainc)
6. [Modules](#modules)
   - [Inputs](#inputs-buttonsc)
   - [Seven segment display](#seven-segment-display-sevensegc)
   - [LCD](#lcd-lcdc)
   - [Temperature sensor](#temperature-sensor-lm35c)
   - [Real time clock and I2C](#real-time-clock-and-i2c-rtcc-i2cc)
   - [Saved settings](#saved-settings-eeprom_cfgc-settingsc)
   - [Heating](#heating-heatingc)
   - [Alarm and buzzer](#alarm-and-buzzer-buzzerc)
   - [Timer](#timer-timerc)
7. [Using the board](#using-the-board)
8. [Menu screens](#menu-screens-menuc)
9. [Default settings](#default-settings)
10. [Timing summary](#timing-summary)
11. [Known issues and limitations](#known-issues-and-limitations)
12. [Building](#building)
13. [Viva notes](#viva-notes)

## Hardware

| Part | Detail |
| --- | --- |
| Microcontroller | PIC18F45K22 |
| Board | Mikroe EasyPIC v7a |
| Clock | 8 MHz external crystal (`_XTAL_FREQ 8000000UL`), instruction clock 2 MHz |
| Temperature sensor | LM35DZ, 10 mV per degree Celsius |
| Real time clock | BU9873 (on a 16 click board), I2C |
| Settings memory | External I2C EEPROM, device address 0xA0 (part number [TO CONFIRM]) |
| Buzzer | Piezo buzzer, part 81103 |
| Display 1 | Four digit seven segment display (temperature, always on) |
| Display 2 | 16x2 character LCD (menus and settings) |
| Heating output | LED on RC0 |

We have no safe way to produce real heat in coursework (a fire or freezing risk), so the LED on RC0 stands in for a heater. It lights while heating is needed and turns off once the target is reached, which simulates a heating system. A real installation would need extra hardware such as a relay or triac and proper isolation, so a real solution would differ from ours.

## Project structure

The MPLAB X project is called `test`. Each module has a `.c` and `.h` file, and `newmain.c` ties them together.

| File | Purpose |
| --- | --- |
| `newmain.c` | Configuration bits, start up and the main loop |
| `timer.c` | Timer 0 interrupt that sets the `tick1ms` flag |
| `buttons.c` | Debounced mode (RA4) and adjust (RA5) buttons |
| `sevenseg.c` | Multiplexed four digit temperature display |
| `lcd.c` | 4 bit LCD driver and temperature text |
| `menu.c` | The 20 LCD screens and what the adjust button does on each |
| `lm35.c` | ADC set up and conversion to tenths of a degree |
| `i2c.c` | Simple master I2C driver (MSSP1) |
| `rtc.c` | BU9873 clock driver (time, date, set time) |
| `eeprom_cfg.c` | Save and load of settings in the I2C EEPROM |
| `settings.c`, `system.h` | The settings structure and its default values |
| `heating.c` | Day or night target, heating window and the heater output |
| `buzzer.c` | Buzzer tones and the alarm check |

`system.c` also exists on disk with the same contents as `settings.c`, but it is not part of the MPLAB X project, so only one copy of the `settings` variable is built.

## Pin map

| Pin | Direction | Used for | File |
| --- | --- | --- | --- |
| RA0 | Output | Seven segment digit 4 select (tenths) | `sevenseg.c` |
| RA1 | Output | Seven segment digit 3 select (units, carries the decimal point) | `sevenseg.c` |
| RA2 | Output | Seven segment digit 2 select (tens) | `sevenseg.c` |
| RA3 | Output | Seven segment digit 1 select (hundreds, blank when zero) | `sevenseg.c` |
| RA4 | Input | Mode button (next screen) | `buttons.c` |
| RA5 | Input | Adjust button (change the value) | `buttons.c` |
| RB0 to RB3 | Output | LCD data lines (4 bit mode) | `lcd.c` |
| RB4 | Output | LCD RS (command or data) | `lcd.c` |
| RB5 | Output | LCD E (enable strobe) | `lcd.c` |
| RC0 | Output | Heating indicator LED | `heating.c` |
| RC2 | Output | Piezo buzzer | `buzzer.c` |
| RC3 | I2C | SCL1 (clock line for the RTC and EEPROM) | `i2c.c` |
| RC4 | I2C | SDA1 (data line for the RTC and EEPROM) | `i2c.c` |
| RD0 to RD6 | Output | Seven segment segments a to g | `sevenseg.c` |
| RD7 | Output | Seven segment decimal point | `sevenseg.c` |
| RE1 | Analogue input | LM35 temperature sensor (channel AN6) | `lm35.c` |

Every pin above is made digital with its `ANSELx` register except RE1, which is analogue.

## How the program runs

The program is a simple "super loop" with one interrupt. Timer 0 raises a flag (`tick1ms`) and the main loop uses that flag to run the fast jobs. Slower jobs run once every 25 passes of the loop.

On start up `main` initialises each module in this order: LM35, seven segment, LCD, buttons, heating, RTC (which also starts the I2C bus), saved settings, buzzer, timer, menu. The RTC has to come before the saved settings because both share the I2C bus.

```c
while(1)
{
    if(tick1ms)                 // Set by the timer interrupt
    {
        tick1ms = 0;            // Clear it so we only run once per tick

        Buttons_Task();         // Debounce the two buttons
        SevenSeg_Task();        // Light the next digit of the display
        Buzzer_Task();          // Toggle the buzzer pin if sounding
    }

    RTC_Task();                 // Reads the clock (internally only every 25th call)
    Alarm_Check();              // Starts the buzzer when the alarm time is reached

    scans++;
    if(scans >= 25)             // Every 25th pass of the loop
    {
        scans = 0;

        temperature10 = LM35_ReadCelsius10();    // Read the temperature (tenths of a degree)
        SevenSeg_SetValue(temperature10);        // Update the seven segment display
        Heating_Update(temperature10);           // Decide whether the heater is on
    }

    Menu_Task(temperature10);   // Draw the current LCD screen and handle button presses
}
```

## Configuration bits (newmain.c)

The chip runs from an external crystal. Everything that could reset or interrupt the program unexpectedly (watchdog, brown out, low voltage programming) is switched off to keep behaviour predictable.

| Setting | Value | Meaning |
| --- | --- | --- |
| `FOSC` | `HSMP` | High speed external crystal, medium power |
| `PLLCFG` | `OFF` | No PLL multiplier |
| `PRICLKEN` | `ON` | Primary clock always enabled |
| `FCMEN` | `OFF` | Fail safe clock monitor off |
| `IESO` | `OFF` | Oscillator switchover off |
| `PWRTEN` | `OFF` | Power up timer off |
| `BOREN` | `OFF` | Brown out reset off |
| `WDTEN` | `OFF` | Watchdog timer off |
| `PBADEN` | `OFF` | PORTB pins start as digital |
| `MCLRE` | `INTMCLR` | MCLR pin is a reset input, not a general pin |
| `LVP` | `OFF` | Low voltage programming off |

## Modules

### Inputs (buttons.c)

Every product needs inputs. We used port A because it is the first set of buttons you see on the right of the board, so it is the easiest for a user to find. Two buttons are enough, because we cycle round the screens instead of giving every setting its own button:

- **RA4** moves to the next screen.
- **RA5** changes the value shown on the current screen.

The buttons are active low, so a press reads as 0. A press only counts after the pin has been low for 20 consecutive ticks, which filters out contact bounce. The press is then reported once (an "event") and cannot repeat until the button is released.

```c
void Buttons_Init(void)
{
    ANSELA = 0x00;          // Make port A digital so the buttons can be read
    TRISAbits.TRISA4 = 1;   // RA4 is an input (mode button)
    TRISAbits.TRISA5 = 1;   // RA5 is an input (adjust button)
}
```

```c
if(modeNow == 0)                       // Button is being pressed (active low)
{
    if(modeCount < 20)
    {
        modeCount++;                   // Count how long it has been held
    }

    if(modeCount == 20 && prevMode == 1)
    {
        modeEvent = 1;                 // Held long enough: register one press
        prevMode = 0;                  // Block repeats until it is released
    }
}
else
{
    modeCount = 0;                     // Released: reset the counter
    prevMode = 1;                      // Allow the next press
}
```

The adjust button works the same way. The menu reads the events with `Button_ModePressed()` and `Button_AdjustPressed()`, which return 1 once and then clear the event.

### Seven segment display (sevenseg.c)

The seven segment display permanently shows the current temperature. This lets the user choose heating settings while knowing the surrounding conditions, for example if the room is 20 degrees and they feel cold, they can set the target higher.

The display needs to look lit all the time. Driving every segment of every digit at once would use a large number of pins, so we multiplex instead. All four digits share the segment lines on port D, and one digit is switched on at a time through RA3 to RA0. `SevenSeg_Task` is called on every tick and lights the next digit, so the four digits are cycled quickly enough that to the user the whole temperature looks lit.

**Whole numbers instead of decimals.** The temperature is held in tenths of a degree, so 235 means 23.5. This simplifies the code and avoids wasting data on decimals, and most people do not need the temperature to be exactly 25.1 degrees. The four digits are split into three whole number digits and one decimal digit, with the decimal point switched on after the third digit. The limit is 999.9 degrees, but if that were ever reached there would almost certainly be a fault. The code makes sure the value cannot go past four digits:

```c
void SevenSeg_SetValue(unsigned int value)
{
    if (value > 9999)
    {
        value = 9999;       // Clamp to the largest value four digits can show
    }

    displayValue = value;
}
```

**Lookup tables.** `seg_code` holds the segments to light for each digit 0 to 9 (bit 0 is segment a, bit 6 is segment g, bit 7 is the decimal point). `digit_select` holds the value written to port A to switch on one digit at a time.

```c
const unsigned char seg_code[10] =
{
    0x3F,   // 0
    0x06,   // 1
    0x5B,   // 2
    0x4F,   // 3
    0x66,   // 4
    0x6D,   // 5
    0x7D,   // 6
    0x07,   // 7
    0x7F,   // 8
    0x6F    // 9
};

const unsigned char digit_select[4] =
{
    8,      // Digit 1 on RA3
    4,      // Digit 2 on RA2
    2,      // Digit 3 on RA1
    1       // Digit 4 on RA0
};
```

**Setup.**

```c
void SevenSeg_Init(void)
{
    ANSELA = 0x00;      // Port A digital
    ANSELD = 0x00;      // Port D digital

    TRISA &= 0xF0;      // RA0 to RA3 are outputs (digit select), RA4 and RA5 untouched
    TRISD = 0x00;       // All of port D is output (segments)

    LATA &= 0xF0;       // All digits off
    LATD = 0x00;        // All segments off
}
```

**Refresh routine.** Each call lights one digit and then moves on to the next.

```c
static unsigned char position = 0;       // Which digit is lit this call (0 to 3)
unsigned char digits[4];

// Split the value into four digits, for example 245 becomes 0, 2, 4, 5
digits[0] = (displayValue / 1000) % 10;
digits[1] = (displayValue / 100) % 10;
digits[2] = (displayValue / 10) % 10;
digits[3] = displayValue % 10;

LATA &= 0xF0;                            // Turn all digits off first to stop ghosting

LATD = seg_code[digits[position]];       // Load the segments for this digit

if(position == 2)
{
    LATD |= 0x80;                        // Decimal point after the third digit
}

if(position == 0 && digits[0] == 0)
{
    LATD = 0x00;                         // Blank a leading zero in the first digit
}

LATA = digit_select[position];           // Turn on the chosen digit

position++;                              // Next digit on the next call
if(position >= 4)
{
    position = 0;                        // Wrap back to the first digit
}
```

### LCD (lcd.c)

The LCD shows either the current temperature or the setting the user is changing. We chose this because text on the seven segment display is very hard to read and words would have to be broken up, as only four characters fit at once.

The LCD also has a limit: 32 characters over 2 rows of 16. Every screen therefore has a short title on the top row (for example "Win Start", "Heating En" and "Alarm En") and the value on the bottom row.

The LCD is driven in 4 bit mode, so only four data lines are needed (RB0 to RB3), plus RS on RB4 and E on RB5. Each byte is sent as two nibbles, high nibble first, and a short pulse on E tells the LCD to read the data lines.

```c
#define LCD_DATA 0x0F   // RB0 to RB3: data lines
#define LCD_RS   0x10   // RB4: register select (0 = command, 1 = character)
#define LCD_E    0x20   // RB5: enable strobe

static void LCD_Strobe(void)
{
    LATB |= LCD_E;       // Raise E so the LCD reads the data lines
    __delay_us(2);
    LATB &= ~LCD_E;      // Lower E to finish the transfer
    __delay_us(2);
}
```

```c
void LCD_Init(void)
{
    ANSELB = 0x00;       // Port B digital
    TRISB = 0x00;        // Port B all outputs
    LATB = 0x00;         // Start with all lines low

    __delay_ms(50);      // Wait for the LCD to power up

    // Wake up sequence required by the LCD controller to enter 4 bit mode
    LCD_Nibble(0x03);
    __delay_ms(5);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x03);
    __delay_us(150);

    LCD_Nibble(0x02);    // Switch to 4 bit mode
    __delay_us(150);

    LCD_Cmd(0x28);       // 4 bit, 2 lines
    LCD_Cmd(0x0C);       // Display on, cursor off
    LCD_Cmd(0x06);       // Cursor moves right after each character
    LCD_Cmd(0x01);       // Clear the display
    __delay_ms(2);       // Clear needs extra time
}
```

`LCD_Goto(row, col)` moves the cursor (row 0 starts at address 0x00 and row 1 at 0x40). `LCD_Print` sends a string. `LCD_PrintTemperature` turns the tenths value into text by pulling out each digit with integer division and adding `'0'` to make the character:

```c
LCD_Print("Temp: ");
LCD_Char((char)((temp10 / 100) + '0'));        // 245 / 100 = 2, tens digit
LCD_Char((char)(((temp10 / 10) % 10) + '0'));  // 245 / 10 = 24, % 10 = 4, units digit
LCD_Char('.');
LCD_Char((char)((temp10 % 10) + '0'));         // 245 % 10 = 5, tenths digit
LCD_Char((char)223);                           // Degree symbol in the LCD character set
LCD_Char('C');
```

### Temperature sensor (lm35.c)

The LM35 outputs 10 mV for every degree Celsius, and it is connected to RE1 (analogue channel AN6). The ADC is a 10 bit converter using the supply voltage as its reference, so each count is about 4.9 mV. The code assumes a 5 V supply, so a reading of 1024 counts would be 5000 mV.

```c
void LM35_Init(void)
{
    OSCCONbits.SCS = 0;     // Use the primary oscillator (the crystal)

    ANSELE = 0x02;          // RE1 is analogue
    TRISEbits.TRISE1 = 1;   // RE1 is an input

    ADCON1 = 0x00;          // Reference voltages are VDD and VSS
    ADCON2 = 0xAD;          // Right justified result, 12 TAD acquisition time, Fosc/16 clock
    ADCON0 = 0x19;          // Select channel AN6 and switch the ADC on
}

unsigned int LM35_ReadCelsius10(void)
{
    unsigned int raw;

    raw = LM35_ReadRaw();   // Start a conversion and wait for the 10 bit result

    // Counts to millivolts. At 10 mV per degree, millivolts equal tenths of a degree
    return (unsigned int)(((unsigned long)raw * 5000UL) / 1024UL);
}
```

Because 10 mV per degree means one millivolt is one tenth of a degree, no further maths is needed: 245 mV is 24.5 degrees. Each ADC count is about 0.5 degrees, so the last digit on the display moves in steps of roughly 0.5 degrees rather than 0.1.

### Real time clock and I2C (rtc.c, i2c.c)

The BU9873 keeps the time and date. It is talked to over I2C using the MSSP1 module on RC3 (SCL) and RC4 (SDA). The bus runs at 100 kHz (`SSP1ADD = 19`, which is 8 MHz divided by 4 and by 20). The I2C driver provides start, repeated start, stop, write and read. Reads use a timeout and return `0xEE` if no data arrives, and the clock task ignores that value.

Things worth knowing about the BU9873:

- Its 7 bit address is 0x32, so the write byte is 0x64 and the read byte is 0x65.
- The register address is sent in the upper four bits of a byte, so the code shifts every register number left by 4 (`reg << 4`).
- The clock is kept in 24 hour mode by writing 0x20 to its first control register.
- Values are stored as BCD (binary coded decimal), so the driver converts to and from normal numbers.

```c
/* Convert decimal (0-99) to Binary-Coded Decimal (BCD) */
static unsigned char dec2bcd(unsigned char val)
{
    return (unsigned char)(((val / 10) << 4) | (val % 10));   // 25 becomes 0x25
}

/* Write a single register on the BU9873 */
static void RTC_WriteRegister(unsigned char reg, unsigned char value)
{
    I2C_Start();
    I2C_Write(RTC_ADDR_W);                      // Address the clock for writing
    I2C_Write((unsigned char)(reg << 4));       // Register number goes in the upper nibble
    I2C_Write(value);
    I2C_Stop();
}
```

**Start up.** `RTC_Init` checks the bus lines are not stuck low, then checks that the clock acknowledges its address. If either check fails the clock is marked "not ready" and the rest of the program carries on without it. If the clock reports that it lost power (or was still in 12 hour mode) it is switched to 24 hour mode and set to 17:15:00 on 26/11/26.

**Reading.** `RTC_Task` reads all seven time and date registers in one burst. It only does this every 25th call, so the I2C bus is not used more than needed. The result is kept in a structure that the rest of the program reads with `RTC_GetTime()`.

**Setting.** `RTC_SetTime` and `RTC_SetDate` clamp their inputs to valid ranges, write the new values to the clock, and also update the local copy straight away so the LCD changes without lag.

### Saved settings (eeprom_cfg.c, settings.c)

All user settings live in one structure called `settings`, with default values set in `settings.c`. To keep them through a power cut they are copied to an external I2C EEPROM on the same bus as the clock.

| EEPROM address | Content |
| --- | --- |
| 0x00 | Signature byte (0x55) showing the memory has been written by this program |
| 0x01, 0x02 | Day temperature, night temperature |
| 0x03, 0x04 | Day start hour, minute |
| 0x05, 0x06 | Night start hour, minute |
| 0x07, 0x08 | Heating window start hour, minute |
| 0x09, 0x0A | Heating window end hour, minute |
| 0x0B, 0x0C | Alarm hour, minute |
| 0x0D | Alarm tone |
| 0x0E | Heating enabled |
| 0x0F | Alarm enabled |

On start up `EEPROM_LoadSettings` reads address 0x00. If it does not hold 0x55 (for example on a blank chip) nothing is loaded and the defaults stay in use. Otherwise every setting is read back. Whenever the user changes a setting in the menu, `EEPROM_SaveSettings` writes the signature and all settings, waiting 6 ms after each byte for the EEPROM to finish its internal write.

### Heating (heating.c)

The heating module decides whether the heater indicator on RC0 should be on. It runs every 25th pass of the main loop with the latest temperature.

1. **Day or night.** The day starts at the day start time and the night starts at the night start time. If the current time is between them it is day mode, otherwise night mode. This works even when the night start is after midnight.
2. **Target.** In day mode the target is the day temperature, otherwise the night temperature. The settings are whole degrees, so the target is multiplied by 10 to match the tenths format (24 becomes 240).
3. **Window.** Heating can only run inside the heating window. A window that crosses midnight (for example 22:00 to 06:00) is handled correctly.
4. **Decision.** The LED is on only if heating is enabled, the time is inside the window, and the temperature is below the target.

```c
if(!settings.heatingEnabled)       // Master switch from the menu
{
    heatingOn = 0;
    LATCbits.LATC0 = 0;
    return;
}

if(!withinWindow)                  // Outside the heating window
{
    heatingOn = 0;
    LATCbits.LATC0 = 0;
    return;
}

if(currentTemp10 < targetTemp10)   // Colder than the target: heat
{
    heatingOn = 1;
    LATCbits.LATC0 = 1;
}
else                               // Warm enough: stop heating
{
    heatingOn = 0;
    LATCbits.LATC0 = 0;
}
```

All times are converted to minutes since midnight (hour times 60 plus minute) so that two times can be compared with a single number. The window check, for example:

```c
if(start < end)
{
    return (now >= start) && (now < end);    // Normal window within one day
}

return (now >= start) || (now < end);        // Window crosses midnight
```

### Alarm and buzzer (buzzer.c)

`Alarm_Check` runs every pass of the main loop. It does nothing if the alarm is disabled. It also does nothing until the minute on the clock changes, so each minute is only checked once. When the hour and minute match the alarm time it starts the buzzer with the selected tone.

```c
static unsigned char lastMinute = 255;   // 255 means "no minute checked yet"

if(!settings.alarmEnabled)
{
    return;                              // Alarm switched off in the menu
}

if(t->minute == lastMinute)
{
    return;                              // Already checked this minute
}

lastMinute = t->minute;                  // Remember the minute we just checked

if(t->hour == settings.alarmHour && t->minute == settings.alarmMinute)
{
    Buzzer_Start(settings.alarmTone);    // Time matches: sound the alarm
}
```

Because the check happens every time the minute changes, the alarm sounds again at the same time every day for as long as it is enabled. There is no one shot mode.

`Buzzer_Task` runs on every tick. While the buzzer is active it flips the pin on RC2 at a rate set by the tone, which makes the piezo sound:

| Tone | Pin toggles every | Pitch |
| --- | --- | --- |
| 0 | 10 ticks | Lower |
| 1 | 3 ticks | Higher |

The buzzer sounds for 2000 ticks and then stops itself.

### Timer (timer.c)

Timer 0 is used as the system tick. It runs as a 16 bit timer from the instruction clock with no prescaler, and is preloaded with `0xFE0C` so it overflows after 500 counts. At the 2 MHz instruction clock that is 250 microseconds. The interrupt reloads the timer and sets the `tick1ms` flag, and the main loop clears the flag after it has run the tick jobs.

```c
volatile unsigned char tick1ms = 0;       // volatile because the ISR changes it

void __interrupt() timer_isr(void)
{
    if(INTCONbits.TMR0IF)                 // Did Timer 0 overflow?
    {
        INTCONbits.TMR0IF = 0;            // Clear the interrupt flag

        TMR0H = 0xFE;                     // Reload so the next overflow is 500 counts away
        TMR0L = 0x0C;

        tick1ms = 1;                      // Tell the main loop a tick has happened
    }
}
```

The flag is a single yes or no value, not a counter. If the main loop is still busy when the next overflow happens, the two ticks are merged into one. See [Timing summary](#timing-summary).

## Using the board

1. The seven segment display always shows the current temperature.
2. The LCD starts on the home screen ("Heating Ctrl" and the temperature).
3. Press **RA4** to move to the next screen. After the last screen it wraps back to the home screen.
4. On a setting screen press **RA5** to change the value. Values go up by one each press and wrap round at their limit. Changes are saved straight away.
5. The LED on **RC0** lights while the controller is calling for heat.
6. The buzzer sounds at the alarm time if the alarm is enabled.

## Menu screens (menu.c)

There are 20 screens, numbered 0 to 19. The adjust button (RA5) only does something on screens that show a setting.

| Screen | Top line | Bottom line | RA5 does |
| --- | --- | --- | --- |
| 0 | Heating Ctrl | Temperature, for example `Temp: 24.5°C` | Nothing |
| 1 | Day Temp | Whole degrees, for example `24C` | +1, from 15 to 30 then back to 15 |
| 2 | Night Temp | Whole degrees | +1, from 10 to 25 then back to 10 |
| 3 | Day Start | `HH:MM` | Hour +1 (0 to 23) |
| 4 | Night Start | `HH:MM` | Hour +1 (0 to 23) |
| 5 | MODE: DAY or MODE: NIGHT | DISABLED, OUT WINDOW, HEAT ON or HEAT OFF | Nothing |
| 6 | Current Time | `HH:MM` | Nothing |
| 7 | Current Date | `DD/MM/YY` | Nothing |
| 8 | Win Start | `HH:MM` | Hour +1 (0 to 23) |
| 9 | Win End | `HH:MM` | Hour +1 (0 to 23) |
| 10 | Alarm Hour | Hour | +1 (0 to 23) |
| 11 | Alarm Minute | Minute | +1 (0 to 59) |
| 12 | Heating En | ON or OFF | Toggle |
| 13 | Alarm En | ON or OFF | Toggle |
| 14 | Alarm Tone | `Tone 0` or `Tone 1` | Toggle |
| 15 | Set RTC Hr | Hour | +1 (0 to 23) |
| 16 | Set RTC Min | Minute | +1 (0 to 59) |
| 17 | Set Day | Day | +1 (1 to 31) |
| 18 | Set Month | Month | +1 (1 to 12) |
| 19 | Set Year | Year (two digits) | +1 (0 to 99) |

Screens 1 to 4 and 8 to 14 save to the EEPROM when changed. Screens 15 to 19 change the clock chip directly.

## Default settings

These are used the first time the board runs, or whenever the EEPROM does not hold a valid signature.

| Setting | Default |
| --- | --- |
| Day temperature | 24 °C |
| Night temperature | 18 °C |
| Day starts | 07:00 |
| Night starts | 22:00 |
| Heating window | 06:30 to 08:00 |
| Alarm | 07:00, tone 0 |
| Heating enabled | Yes |
| Alarm enabled | Yes |

With these defaults the heater only runs between 06:30 and 08:00, so outside that time the LED stays off whatever the temperature is. To demonstrate heating at any other time, change the window on screens 8 and 9 or set the clock on screens 15 and 16.

## Timing summary

All fast jobs are counted in ticks. The timer is set up for a 250 microsecond tick (see [Timer](#timer-timerc)), so if every tick were serviced the times would be:

| Job | Ticks | Time at 250 µs per tick |
| --- | --- | --- |
| Button debounce | 20 | 5 ms |
| Seven segment, one digit | 1 | 250 µs (all four digits every 1 ms) |
| Buzzer tone 0, pin toggle | 10 | 2.5 ms (about 200 Hz) |
| Buzzer tone 1, pin toggle | 3 | 0.75 ms (about 667 Hz) |
| Buzzer duration | 2000 | 500 ms |

In practice the main loop is much slower than 250 µs per pass. `Menu_Task` redraws the LCD on every pass and each character costs about 50 µs of delay, so one pass takes several times longer than a tick. The flag is only a yes or no value, so ticks that arrive during a long pass are merged and each tick job runs at most once per pass. The real times are therefore longer than the table. [TO CONFIRM: measure the real tick interval, for example by toggling a spare pin in the main loop.]

The temperature is read, and the heater updated, every 25th pass of the loop. The clock is read over I2C every 25th call of `RTC_Task`.

## Known issues and limitations

- **Tick rate.** The flag is called `tick1ms`, but the timer preload gives 250 µs, and the real rate depends on how long each main loop pass takes (see above).
- **Alarm repeats daily.** The alarm sounds every day at the set time while enabled. There is no one shot alarm.
- **Some minutes cannot be set.** The menu only adjusts the hour for day start, night start, window start and window end. Their minutes stay at the defaults (the window start default is 06:30).
- **Saving blocks the program.** Each change writes all 16 bytes to the EEPROM with a 6 ms wait per byte, so the program stalls for about 100 ms and the display holds on one digit for that time.
- **No hysteresis.** The heater switches the instant the temperature crosses the target, so near the target the LED could flicker.
- **Temperature resolution.** The ADC steps are about 0.5 degrees, so the tenths digit is not accurate to 0.1 degrees. The conversion also assumes a 5 V supply.
- **Loaded settings are not checked.** If the EEPROM holds a valid signature but corrupted values, they are used as they are.
- **Date is not checked against the month.** The day can go up to 31 in any month.
- **Seven segment range.** The display can only show up to 999.9 degrees. The value is clamped, and anything near that limit would indicate a fault.
- **Simulated heating.** Heating is an LED. A real system would need suitable power switching hardware.

## Building

The project is an MPLAB X project (named `test`) for the PIC18F45K22 and builds with the XC8 compiler. MPLAB X generates the `Makefile` and the `nbproject` folder, so no manual make steps are needed. Open the project in MPLAB X, build it, and program the board. [TO CONFIRM: MPLAB X and XC8 versions used.]

## Viva notes

**Why multiplex the seven segment display?** Lighting all four digits at once would need a separate set of segment pins for each digit. Sharing one set of segment lines and switching one digit at a time uses 8 plus 4 pins instead of 32, and it is fast enough that the eye sees all four lit.

**Why store the temperature as a whole number in tenths?** It avoids floating point maths and decimal storage on a small chip. 235 is shown as 23.5 by placing the decimal point after the third digit.

**How is the temperature calculated?** The LM35 gives 10 mV per degree. A 10 bit reading is scaled to millivolts (reading times 5000 divided by 1024), and because 10 mV is one degree, the millivolt value is the temperature in tenths of a degree.

**How do you stop one button press counting many times?** The pin must stay low for 20 ticks before it counts, and then a press cannot count again until the button has been released.

**Why use an interrupt for the tick?** Timer 0 gives a regular beat without the main loop having to measure time, so the display and buttons are serviced at a steady pace.

**How does the heating window handle times past midnight?** Times are turned into minutes since midnight. If the start is earlier than the end the window is a simple range. If not, the window runs through midnight, so a time is inside if it is after the start or before the end.

**How do settings survive a power cut?** They are stored in an external EEPROM with a signature byte. On start up they are only loaded if the signature is present, otherwise the defaults are used.

**What would you improve?** Add hysteresis to the heater, count ticks properly in the interrupt, write only the changed byte to the EEPROM, add a one shot alarm option, validate values loaded from the EEPROM, and add minute adjustment for the day, night and window times.
