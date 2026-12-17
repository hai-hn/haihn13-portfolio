# STM32 Nucleo-144 — NUCLEO-H743ZI2

**Reference board · STM32H7 study**

## Overview

The MB1364 board combines the STM32H743ZIT6 with an onboard STLINK-V3E debugger. The debugger provides a way to inspect memory and peripheral registers during DMA transfers.

## Board architecture

```mermaid
flowchart TD
    PC[Development PC] -->|USB| DBG[STLINK-V3E]
    DBG <-->|SWD| MCU[STM32H743ZIT6 · Arm Cortex-M7]
    MCU <-->|RMII| PHY[Ethernet PHY]
    PHY <--> LAN[RJ45]
    MCU <--> USB[USB OTG FS]
    MCU <--> IO[ST Zio and Morpho headers]
```

## Planned study

The initial study goal is to capture samples with timer-triggered ADC and DMA, then examine how buffer placement and data cache maintenance affect CPU access to the samples.

## Board and MCU references

- [ST UM2407 — STM32H7 Nucleo-144 board layout, jumpers and connectors](https://www.st.com/content/ccc/resource/technical/document/user_manual/group1/95/1a/9a/89/87/6a/45/70/DM00499160/files/DM00499160.pdf/jcr%3Acontent/translations/en.DM00499160.pdf)
- [STM32H743ZI datasheet and RM0433 reference manual](https://www.st.com/en/microcontrollers-microprocessors/stm32h743zi.html#documentation)
- [STM32CubeH7 firmware and examples](https://github.com/STMicroelectronics/STM32CubeH7)

[STM32 architecture notes](../../technical-notes/01-processor-and-soc-architecture/stmicroelectronics/stm32/) · [Development boards](../)
