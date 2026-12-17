# STM32

## Experience

Embedded systems teaching and hands-on training.

## Related work

[STM32 teaching](../../../../teaching/07-stm32-embedded/) · [STM32 development boards](../../../../development-boards/stm32/)

## STM32H7 reference board

**NUCLEO-H743ZI2 (MB1364)** is the reference for planned STM32H7 study. It pairs an STM32H743ZIT6 (Arm Cortex-M7) with an onboard STLINK-V3E debugger, Ethernet and USB OTG FS.

The initial study goal is to capture samples with timer-triggered ADC and DMA, then examine how buffer placement and data cache maintenance affect CPU access to the samples.

- [ST UM2407 — STM32H7 Nucleo-144 board layout, jumpers and connectors](https://www.st.com/content/ccc/resource/technical/document/user_manual/group1/95/1a/9a/89/87/6a/45/70/DM00499160/files/DM00499160.pdf/jcr%3Acontent/translations/en.DM00499160.pdf)
- [STM32H743ZI datasheet and RM0433 reference manual](https://www.st.com/en/microcontrollers-microprocessors/stm32h743zi.html#documentation)
- [STM32CubeH7 firmware and examples](https://github.com/STMicroelectronics/STM32CubeH7)

## Architecture and manufacturer references

- [STMicroelectronics — STM32 documentation library](https://www.st.com/en/microcontrollers-microprocessors/stm32-32-bit-arm-cortex-mcus/documentation.html) — select the reference manual for the exact MCU.

## Technical focus

Cortex-M core, interrupts, timers, DMA and memory-mapped peripherals. Bus topology and peripheral availability vary by series.
