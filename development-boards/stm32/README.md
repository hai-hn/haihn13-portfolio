# STM32 Nucleo-144 — NUCLEO-H743ZI2

**Reference board · STM32H7 study**

## Overview

<p align="center"><img src="images/mb1364e.jpg" width="620" alt="MB1364E Nucleo-144 board, top and bottom views"></p>

*MB1364E board layout, top and bottom. The [Zephyr reference photo](https://github.com/zephyrproject-rtos/zephyr/blob/main/boards/st/nucleo_h723zg/doc/img/nucleo_h723zg.jpg) shows the shared PCB layout used by the H723ZG and H743ZI2 variants. The target MCU for this study is the STM32H743ZIT6.*

The NUCLEO-H743ZI2 (MB1364) pairs an STM32H743ZIT6 with an onboard STLINK-V3E debugger. The Cortex-M7 can process one block of samples while DMA transfers the next block into SRAM.

## Board-level architecture

![STM32H743ZIT6 core, memory, buses and board connections](images/architecture.svg)

## Hardware interfaces

| Board connection | MCU interface | Function |
|---|---|---|
| STLINK-V3E | SWD and USART3 | Program and debug the MCU over SWD. The virtual COM port carries serial logs over USART3. |
| RJ45 (CN14) | Ethernet MAC → RMII → external PHY | 10/100 Mb/s Ethernet |
| Micro-AB (CN13) | USB OTG FS | Application USB port, separate from the debugger connection |
| ST Zio and ST morpho | GPIO and alternate functions | Connect sensors and external modules. Check the pin assignments in UM2407 for signals shared with onboard peripherals. |
| B1, B2 and LD1–LD3 | GPIO and NRST | User input, hardware reset and three application LEDs |

## Memory architecture

| Memory | Capacity | Typical use |
|---|---:|---|
| Internal Flash | 2 MB | Firmware and constants |
| ITCM / DTCM | 64 KB / 128 KB | Time-critical code and CPU working data |
| D1 AXI SRAM | 512 KB | Large data buffers and application workspace |
| D2 SRAM1 / SRAM2 / SRAM3 | 128 + 128 + 32 KB | Buffers accessible to DMA1 and DMA2 |
| D3 SRAM4 | 64 KB | Data for peripherals in the D3 domain |

## Planned study — timer-triggered ADC capture

![Timer trigger, ADC1, DMA1, SRAM buffer and Cortex-M7 interrupt path](images/adc-dma.svg)

A timer sets the sampling rate. Each ADC1 conversion requests a DMA transfer through the DMAMUX. DMA1 writes the result into a circular buffer in D2 SRAM1. Half-transfer and transfer-complete interrupts tell the CPU which half is ready.

Two decisions affect whether the CPU reads valid samples.

- **Buffer placement.** DMA1 cannot access DTCM. Place the buffer in D2 SRAM1 and verify its address in the linker map.
- **Cache policy.** Start with a non-cacheable buffer configured through the MPU. Then compare it with a cacheable buffer whose halves occupy separate, complete cache lines. Invalidate each receive region before DMA takes ownership and again before the CPU reads the completed data. Finish processing before DMA wraps back to that half.

## Board and MCU references

- [ST UM2407 — STM32H7 Nucleo-144 board layout, jumpers and connectors](https://www.st.com/content/ccc/resource/technical/document/user_manual/group1/95/1a/9a/89/87/6a/45/70/DM00499160/files/DM00499160.pdf/jcr%3Acontent/translations/en.DM00499160.pdf)
- [STM32H743ZI datasheet and RM0433 reference manual](https://www.st.com/en/microcontrollers-microprocessors/stm32h743zi.html#documentation)
- [STM32CubeH7 firmware and examples](https://github.com/STMicroelectronics/STM32CubeH7)

[STM32 architecture notes](../../technical-notes/01-processor-and-soc-architecture/stmicroelectronics/stm32/) · [Development boards](../)
