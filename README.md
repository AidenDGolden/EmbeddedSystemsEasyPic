# EmbeddedSystemsEasyPic

A programmable heating controller built on a Mikroe EasyPIC v7a board with a PIC18F45K22. It reads the room temperature, shows it permanently on a four digit seven segment display, lets the user change settings on a 16x2 LCD using two buttons, and switches a heating indicator (an LED on RC0) on and off to hold a target temperature. A real time clock drives day and night targets, a heating window and an alarm.

## Contents

1. [Hardware](#hardware)
2. [Pin map](#pin-map)
3. [Configuration bits](#configuration-bits-newmainc)
4. [Features](#features)
   - [Inputs](#inputs-buttonsc)
   - [Seven segment display](#seven-segment-display-sevensegc)
   - [LCD](#lcd-lcdc)
   - [Heating](#heating-heatingc)
   - [Timer and alarm](#timer-and-alarm)
5. [Settings menu](#settings-menu)
6. [Temperature format](#temperature-format)
7. [Limitations](#limitations)

## Hardware

| Part | Detail |
| --- | --- |
| Microcontroller | PIC18F45K22 |
| Board | Mikroe EasyPIC v7a |
| Clock | 8 MHz external crystal (`_XTAL_FREQ 8000000UL`) |
| Temperature sensor | LM35DZ |
| Real time clock | BU9873 (16 click board) |
| Buzzer | Piezo buzzer, part 81103 |
| Display 1 | Four digit seven segment display (temperature, always on) |
| Display 2 | 16x2 character LCD (settings and menus) |
| Heating output | LED on RC0 |

We have no safe way to produce real heat in a coursework setting (a fire or freezing risk), so the LED on RC0 stands in for a heater. It lights while "heating" and turns off once the target temperature is reached, which simulates a heating and cooling system. A real installation would need extra hardware such as a relay or triac and suitable isolation, so a real solution would differ from ours.

## Pin map

| Pin | Direction | Used for | File |
| --- | --- | --- | --- |
| RA0 to RA3 | Output | Seven segment digit select (one pin per digit) | `sevenseg.c` |
| RA4 | Input | Mode button (cycles through settings) | `buttons.c` |
| RA5 | Input | Adjust button (changes the selected value up) | `buttons.c` |
| RB0 to RB3 | Output | LCD data lines (4 bit mode) | `lcd.c` |
| RB4 | Output | LCD RS | `lcd.c` |
| RB5 | Output | LCD E (enable strobe) | `lcd.c` |
| RC0 | Output | Heating indicator LED | `heating.c` |
| RD0 to RD6 | Output | Seven segment segments a to g | `sevenseg.c` |
| RD7 | Output | Seven segment decimal point | `sevenseg.c` |
| [NEED TO DO] | Input | LM35 temperature sensor (ADC channel) | |
| [NEED TO DO] | Output | Piezo buzzer | `buzzer.c` |
| [NEED TO DO] | I/O | BU9873 real time clock connection | `rtc.c` |

All of ports A, B, C and D are set to digital with the `ANSELx` registers, except the analogue sensor pin. [NEED TO DO: ADC pin.]

## Configuration bits (newmain.c)

The chip runs from an external crystal. Everything that could interrupt or reset the program unexpectedly (watchdog, brown out, low voltage programming) is switched off to keep behaviour predictable.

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

## Features

### Inputs (buttons.c)

Every product needs inputs. We used port A because it is the first set of buttons you see on the right of the board, so it is the easiest for a user to find. Two buttons are enough:

- **RA4** cycles round the settings.
- **RA5** changes the value of the setting currently shown.

We cycle round the settings instead of giving each one its own button, which keeps the board simple to use. A short user guide will explain the buttons, although they are easy to understand without it.

```c
void Buttons_Init(void)
{
    ANSELA = 0x00;          // Make all of port A digital (buttons must be digital to read)
    TRISAbits.TRISA4 = 1;   // RA4 is an input (mode button)
    TRISAbits.TRISA5 = 1;   // RA5 is an input (adjust button)
}
```

Button state is kept in static variables, so each press is registered once:

```c
static unsigned char modeEvent = 0;     // Set when a mode press has been detected
static unsigned char adjustEvent = 0;   // Set when an adjust press has been detected

static unsigned char prevMode = 1;      // Previous mode button state (1 = not pressed)
static unsigned char prevAdjust = 1;    // Previous adjust button state (1 = not pressed)

static unsigned char modeCount = 0;     // Counter for the mode button
static unsigned char adjustCount = 0;   // Counter for the adjust button
```

### Seven segment display (sevenseg.c)

The seven segment display permanently shows the current temperature. This lets the user choose heating settings while knowing the surrounding conditions, for example if the room is 20 degrees and they feel cold, they can set the target higher.

The display needs to look lit all the time. Driving every segment of every digit at once would use up a large number of pins, so we multiplex instead. One digit is lit at a time and we move through the four digits fast enough that it looks to the user as if the whole temperature is displayed.

**Whole numbers instead of decimals.** The temperature is stored in tenths of a degree, so 235 means 23.5. This simplifies the code and avoids wasting data on decimals that are rarely needed, because most people do not need the temperature to be exactly 25.1 degrees. The four digits are split into three whole number digits and one decimal digit. The limit is a maximum of 999.9 degrees, but if that were ever reached there would almost certainly be a fault. The code makes sure the value cannot go past the bounds:

```c
if (value > 9999)
{
    value = 9999;   // Clamp to the largest value four digits can show
}
```

**Segment codes.** Each digit 0 to 9 maps to the segments that must be lit (bit 0 is segment a, bit 6 is segment g, bit 7 is the decimal point):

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

**Refresh routine.** Each call lights one digit and then moves on to the next:

```c
static unsigned char position = 0;   // Which digit is lit this call (0 to 3)

unsigned char digits[4];

// Split the value into four digits, for example 9999 becomes 9, 9, 9, 9
digits[0] = (displayValue / 1000) % 10;   // Thousands digit  (9---)
digits[1] = (displayValue / 100) % 10;    // Hundreds digit   (-9--)
digits[2] = (displayValue / 10) % 10;     // Tens digit       (--9-)
digits[3] = displayValue % 10;            // Units digit      (---9)

LATA &= 0xF0;                             // Turn all digits off first to stop ghosting

LATD = seg_code[digits[position]];        // Load the segments for this digit

if (position == 2)
{
    LATD |= 0x80;                         // Add the decimal point after the third digit
}

if (position == 0 && digits[0] == 0)
{
    LATD = 0x00;                          // Blank a leading zero
}

LATA = digit_select[position];            // Turn on the chosen digit

position++;                               // Move to the next digit for the next call

if (position >= 4)
{
    position = 0;                         // Wrap back to the first digit
}
```

### LCD (lcd.c)

The LCD shows either the current temperature or the setting the user is changing. We chose this because text on the seven segment display is hard to read and words would have to be broken up, as only four characters fit at once.

The LCD also has a limit: 32 characters over 2 rows of 16. Setting names therefore have to be shortened (for example winter becomes WIN and alarm becomes ALR) so that the setting being changed and its value both fit on screen.

The LCD is driven in 4 bit mode, so only four data lines are needed. A strobe on the E line tells the LCD to read what is on the data lines.

```c
#include <xc.h>
#define _XTAL_FREQ 8000000UL   // Crystal frequency, needed by the __delay macros
#include "lcd.h"

#define LCD_DATA 0x0F   // RB0 to RB3: data lines
#define LCD_RS   0x10   // RB4: register select (command or data)
#define LCD_E    0x20   // RB5: enable strobe
```

```c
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

### Heating (heating.c)

The heating module holds the state used to decide whether the heater indicator is on, and sets up the output pin. RC0 is configured as a digital output and starts off.

```c
#include <xc.h>

#include "heating.h"
#include "settings.h"
#include "rtc.h"

static unsigned char heatingOn = 0;       // 1 while the heater is switched on
static unsigned char dayMode = 1;         // 1 for day target, 0 for night target
static unsigned char withinWindow = 0;    // 1 while the time is inside the heating window
static unsigned int targetTemp10 = 240;   // Target in tenths of a degree (240 = 24.0)
```

```c
ANSELC = 0x00;               // Port C digital

TRISCbits.TRISC0 = 0;        // RC0 is an output (heating indicator)

LATCbits.LATC0 = 0;          // Heating starts off
```

### Timer and alarm

- The timer is initialised in `timer.c`.
- The timer settings are stored on the board in `settings.c`.
- The check runs through `Alarm_check` in `buzzer.c`. It reads the time from the RTC (the clock) and checks whether the alarm is enabled. If it is, it checks whether the current time is within the minute set for the alarm. If so, it plays the selected tone, which is held in settings.
- The alarm can be reactivated if the time rolls back (for example if the clock is changed), but otherwise a recurring alarm is not possible. It was not required.

## Settings menu

Press **RA4** to move to the next setting and **RA5** to change its value. The settings appear in this order:

| Order | Setting | LCD short name |
| --- | --- | --- |
| 1 | Day temperature | [NEED TO DO] |
| 2 | Night temperature | [NEED TO DO] |
| 3 | Day hour | [NEED TO DO] |
| 4 | Day minute | [NEED TO DO] |
| 5 | Night hour | [NEED TO DO] |
| 6 | Night minute | [NEED TO DO] |
| 7 | Window start hour | [NEED TO DO] |
| 8 | Window start minute | [NEED TO DO] |
| 9 | Window end hour | [NEED TO DO] |
| 10 | Window end minute | [NEED TO DO] |
| 11 | Alarm hour | [NEED TO DO] |
| 12 | Alarm minute | [NEED TO DO] |
| 13 | Alarm tone | [NEED TO DO] |
| 14 | Heating enabled | [NEED TO DO] |
| 15 | Alarm enabled | [NEED TO DO] |

## Temperature format

The LM35 gives a voltage proportional to temperature. The ADC reading is converted to a whole number in tenths of a degree Celsius, so 245 represents 24.5 degrees. To show it on the LCD, the digits are pulled out with integer division and turned into characters by adding `'0'`. For example, the first digit is:

```c
LCD_Char((char)((temp10 / 100) + '0'));   // 245 / 100 = 2, then add '0' to get the character '2'
```

## Limitations

- The seven segment display can only show up to 999.9 degrees. The value is clamped, and anything near that limit would indicate a fault.
- The LCD fits 32 characters (2 rows of 16), so setting names are shortened.
- Alarms do not repeat daily. One alarm time can be set and it is only reactivated if the clock rolls back.
- Heating is simulated with an LED. A real system would need suitable power switching hardware.
