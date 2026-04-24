<!-- Please do not change this logo with link -->

<a target="_blank" href="https://www.microchip.com/" id="top-of-page">
   <picture>
      <source media="(prefers-color-scheme: light)" srcset="images/mchp_logo_light.png" width="350">
      <source media="(prefers-color-scheme: dark)" srcset="images/mchp_logo_dark.png" width="350">
      <img alt="Microchip Technologies Inc." src="https://www.microchip.com/content/experience-fragments/mchp/en_us/site/header/master/_jcr_content/root/responsivegrid/header/logo.coreimg.100.300.png/1605828081463/microchip.png">
   </picture>
</a>

# Using the Real-Time Counter (RTC) as an Alarm Timer for PIC32CM Devices

This example project uses the PIC32CM PL10 Curiosity Nano to demonstrate how to use the Real-Time Counter (RTC) peripheral as an alarm timer. The RTC is configured to generate an alarm 20 seconds after the application starts running. In the meantime, the current system time is displayed on the terminal and is updated every second. Once the alarm is triggered, a message is displayed on the terminal and LED0 on the board is turned on. The application then carries on displaying the system time on the terminal.

## Related Documentation

- [PIC32CM PL10 Product Page](https://www.microchip.com/en-us/products/microcontrollers/32-bit-mcus/pic32-sam/pic32cm-pl10?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC32CM-PL10&utm_content=pic32cmpl10-cnano-rtc-alarm-vscode-harmony-github&utm_bu=MCU08)
- [PIC32CM PL10 Curiosity Nano Pinout](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU08/ProductDocuments/BoardDesignFiles/PIC32CM-PL10-Curiosity-Nano-Pinout.pdf)
- [Curiosity Nano Explorer Pinouts](https://ww1.microchip.com/downloads/aemDocuments/documents/MCU08/ProductDocuments/BoardDesignFiles/Curiosity-Nano-Explorer-Pinouts.pdf)

## Software Used

- [MPLAB® Tools for VS Code® v1.2.3](https://www.microchip.com/en-us/tools-resources/develop/mplab-tools-vs-code?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC32CM-PL10&utm_content=pic32cmpl10-cnano-rtc-alarm-vscode-harmony-github&utm_bu=MCU08)
- [MPLAB® XC32 v5.00](https://www.microchip.com/en-us/tools-resources/develop/mplab-xc-compilers/xc32?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC32CM-PL10&utm_content=pic32cmpl10-cnano-rtc-alarm-vscode-harmony-github&utm_bu=MCU08)
- [Microchip PIC32CM-PL10 Series Device Support v1.2.329](https://packs.download.microchip.com/Microchip.PIC32CM-PL_DFP.1.2.329.atpack)

## Hardware Used

- [PIC32CM PL10 Curiosity Nano](https://www.microchip.com/en-us/development-tool/EV10P22A?utm_source=GitHub&utm_medium=TextLink&utm_campaign=MCU8_PIC32CM-PL10&utm_content=pic32cmpl10-cnano-rtc-alarm-vscode-harmony-github&utm_bu=MCU08)

![EV10P22A.png](images/EV10P22A.png)

- USB Type-C® to USB-A 2.0 cable

## Operation

### Clock/Calendar Mode
In this example, the RTC is operating in Clock/Calendar mode, incrementing on every 0-to-1 transition of the RTC source clock. The selected clock source and RTC prescaler must be configured to provide a 1 Hz clock to the counter for correct operation in this mode.

The time and date can be read from or written to the Clock value register (`CLOCK`) in a 32-bit time/date format. 

Time is represented as:
- Seconds
- Minutes
- Hours  
    - Hours can be represented in either 12- or 24-hour format, selected by the Clock Representation bit in the Control A register (`CTRLA.CLKREP`). This bit can only be changed while the RTC is disabled.

Date is represented as:

- Day as the numeric day of the month (starting at 1)
- Month as the numeric month of the year (1 = January, 2 = February, etc.)
- Year as a value from 0x00 to 0x3F 
    - This value must be added to a user-defined reference year. The reference year must be a leap year (2016, 2020, etc.) For example, the year value 0x2D, added to a reference year 2016, represents the year 2061.

### Alarm Timer
The Clock value is continuously compared with the Alarm registers and when a match occurs, an interrupt flag is set on the next 0-to-1 transition of the RTC source clock. The application software will then handle the alarm interrupt and display the alarm message. If Clear on Compare Match is enabled, the counter is cleared when an alarm match occurs. For this example, the Clear on Compare Match setting is disabled to continue displaying the system time after the alarm is triggered. 

#### Figure 1. RTC Alarm Operation Flowchart
![RTC Operation Flowchart](images/RTCAlarmFlowchart.png)

## Opening projects in VS Code

1. Open VS Code. If not already in the system, download and install the latest version of VS Code and the MPLAB Tools for VS Code extension.
2. If not already on the system, download and install the XC32 C-Compiler v5.00 or newer.
3. Clone or download this project from GitHub to your local machine.
4. If downloaded as a `.zip` file, extract the files to a location preferably as close as possible to the root directory (e.g., C:/) before going to the next step.
5. In VS code, go to *File>Open Folder*. Navigate to the location where the project was extracted and select the `pic32cmpl10-cnano-rtc-alarm-vscode-harmony` folder. Click the **Select Folder** button to open the project. The MPLAB Tools for VS Code will automatically detect it as an MPLAB project.

#### Figure 2. Open Folder Under File Tab
![Open Folder Under File Tab](images/OpenFolder.png)

#### Figure 3. Open Folder Window
![Open Project Window](images/OpenProject.png)

## Running the Example Project

1. Connect the Debug USB port of the PIC32CM PL10 Curiosity Nano to a PC using the USB Type-C to USB-A 2.0 cable.

2. Click the **Run and Debug** button in the VS Code side bar and select the MPLAB Debugger in the command menu. 

#### Figure 4. Run and Debug Button
![Run and Debug Button](images/RunAndDebug.png)

3. Select the Debugger and Debug tool in the Command palette.

#### Figure 5. Select Debugger
![Select Debugger](images/Debugger.png)

#### Figure 6. Select Debug Tool
![Select Debug Tool](images/DebugTool.png)

4. Verify that the program is running (see figure below).

#### Figure 7. Program Complete
![Program Complete](images/ProgramRunning.png)

5. To view the output, launch MPLAB Data Visualizer by pressing CTRL + Shift + P and typing `MPLAB: Data Visualizer` in the VS Code Command palette.
#### Figure 8. Data Visualizer Window
![Data Visualizer Window](images/DataVisualizer.png)

6. In MPLAB Data Visualizer, find the Serial COM port for the PIC32CM PL10 Curiosity Nano. Click the Gear icon to check that the serial port settings match the  Serial Communication Universal Synchronous/Asynchronous Receiver/Transmitter (SERCOM USART) settings [here](#sercom-usart-configuration). Click the **Display as text in the terminal** button to view the terminal output. It will show the demo banner and the current system time. 

#### Figure 9. Location of Display as Text Button
![Location of Display as Text Button](images/DisplayTerminal.png)

#### Figure 10. Initial State While Waiting for Alarm
![Initial State While Waiting for Alarm](images/RTCInit.png)

7. Once the system time reaches 12:00:20, the message `Alarm Triggered !!!!!!!!` will be displayed, followed by the current system time again in the next line.

#### Figure 11. Alarm Triggered State
![Alarm Triggered State](images/RTCTriggered.png)

## MPLAB Code Configurator (MCC) Project Configuration
This example project already comes preconfigured to work out of the box. To view or verify the configuration of the individual components of the application, the example project can be opened by launching MCC and opening the MCC configuration.

#### Figure 12. Project Components
![Project Components](images/ProjectGraph.png)

### Clock Configuration
Open the Clock Configurator tool from the Plugins section in the **Project Graph** tab to verify that the RTC clock is 1.024 kHz.
#### Figure 13. Clock Configuration
![Clock Configuration](images/ClockConfig.png)

### Pin Configuration
Open the Pin Configurator tool from the Plugins section in the **Project Graph** tab to verify that the following pins are configured as expected in the Pin Settings table.
#### Figure 14. Pin Configuration
![Pin Configuration](images/PinConfig.png)

### RTC Configuration
In the **Project Graph** tab, click the RTC block to open the RTC Configuration window and verify that the RTC is configured as below. 
#### Figure 15. RTC Configuration 
![RTC Configuration](images/RTCAlarmConfig.png)

<a name="sercom-usart-configuration"></a>

### SERCOM USART Configuration
In the **Project Graph** tab, click the SERCOM1 block to open the SERCOM1 USART Configuration window and verify that the SERCOM is configured as below.

#### Figure 16. SERCOM USART Configuration
![SERCOM USART Configuration](images/SERCOMConfig.png)

### STDIO Configuration
In the **Project Graph** tab, click the STDIO block to open the STDIO Configuration window and verify that the STDIO is configured as below. 

#### Figure 17. STDIO Configuration
![STDIO Configuration](images/STDIOConfig.png)

## Application Source Code
The application source code is located in the `main.c` file.

### Include Headers and Global Variables
```c
#include "definitions.h" // SYS function prototypes
#include <stdbool.h>     // Defines true
#include <stddef.h>      // Defines NULL
#include <stdlib.h>      // Defines EXIT_FAILURE

bool alarm_triggered;   // Flag to indicate if alarm has been triggered
```

### `Main()`Application Code
```c
int main ( void )
{
    /* Initialize all modules */
    SYS_Initialize ( NULL );
    struct tm sys_time;
    struct tm alarm_time;

    alarm_triggered = false;

    //06-01-2025 12:00:00 Monday
    sys_time.tm_hour = 12;      /* hour [0,23] */
    sys_time.tm_sec = 00;       /* seconds [0,61] */
    sys_time.tm_min = 00;       /* minutes [0,59] */
    sys_time.tm_mon = 0;        /* month of year [0,11] */
    sys_time.tm_year = 125;     /* years since 1900 */
    sys_time.tm_mday = 6;      /* day of month [1,31] */
    sys_time.tm_wday = 1;       /* day of week [0,6] (Sunday = 0) */
                                /* tm_yday - day of year [0,365] */
                                /* tm_isdst - daylight savings flag */

    //06-01-2025 12:00:20 Monday
    alarm_time.tm_hour = 12;
    alarm_time.tm_sec = 20;
    alarm_time.tm_min = 00;
    alarm_time.tm_mon = 0;
    alarm_time.tm_year = 125;
    alarm_time.tm_mday = 6;
    alarm_time.tm_wday = 1;

    printf("\r\n---------------------------------------------------------");
    printf("\r\n                    RTC Alarm Demo                 ");
    printf("\r\n---------------------------------------------------------\r\n");

    RTC_RTCCCallbackRegister(RTC_Callback, (uintptr_t) NULL);

    RTC_RTCCTimeSet(&sys_time);
    RTC_RTCCAlarmSet(&alarm_time, RTC_ALARM_MASK_HHMMSS);

    printf("\r\nThe Alarm will trigger at 12:00:20\n\r\n");

    while ( true )
    {
        RTC_RTCCTimeGet(&sys_time);
        printf("System time is:   %02d:%02d:%02d\r",sys_time.tm_hour, sys_time.tm_min, sys_time.tm_sec);

        if(alarm_triggered == true)
        {
            printf("\n\rAlarm Triggered !!!!!!!!\r\n");
            alarm_triggered = false;
        }
    }

    /* Execution should not come here during normal operation */

    return ( EXIT_FAILURE );
}
```
### Interrupt Handler Code
```c
void RTC_Callback(RTC_CLOCK_INT_MASK int_cause , uintptr_t  context)
{
    if (int_cause & RTC_CLOCK_INT_MASK_ALARM0)
    {
        alarm_triggered = true;
        LED0_Toggle();
    }
}
```

## Conclusion
The RTC peripheral enables a wide array of practical and precise timing solutions through its Clock/Calendar mode feature. More than just keeping the system time, the RTC can be easily configured to generate single or multiple alarms to trigger events or signal the passing of a set time and date. Using MCC Harmony further simplifies the configuration of the RTC and the creation of the application software to implement this use case in the easiest way possible.

## Related Projects
- [Using the Real-Time Counter (RTC) as a Periodic Counter for PIC32CM Devices](https://github.com/microchip-pic-avr-examples/pic32cmpl10-cnano-rtc-periodic-vscode-harmony.git)