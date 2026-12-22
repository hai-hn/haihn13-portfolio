# STM32 — Cortex-M Microcontrollers (STM32H7 Reference)

[Processor and SoC architecture](../../)

## Engineering context

Embedded systems training and teaching context. STM32H743ZI is used here as an architectural study reference, not as evidence of a completed commercial STM32H7 product.

[NUCLEO-H743ZI2 reference board](../../../../development-boards/stm32/)

## Architecture

<p align="center">
  <img src="stm32h7-architecture.svg" alt="Conceptual STM32H743 memory and peripheral domains" width="650">
</p>

*Simplified H743-specific reference, not all STM32 devices share this topology.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| CPU | Arm Cortex-M7 with instruction/data cache and tightly coupled memory interfaces. |
| Memory | On-chip flash, ITCM/DTCM RAM and SRAM regions with distinct access characteristics. |
| D1 domain | High-performance AXI matrix and associated memory/data-processing peripherals. |
| D2 domain | AHB-based peripheral and DMA subsystem, including communication interfaces according to variant. |
| D3 domain | Lower-power AHB peripheral domain and associated system-management resources. |
| Interrupts / DMA | NVIC, timers and multiple DMA engines; DMA accessibility depends on the memory region and master. |

## Integration considerations

- Select memory placement based on CPU latency and DMA access requirements, rather than assuming every DMA engine can access every RAM.
- On cache-enabled systems, account for cache maintenance and alignment where required by non-coherent DMA.
- Confirm pin multiplexing, peripheral clock/reset configuration, board wiring and the exact MCU reference manual.

## Manufacturer references

- [ST RM0433 — STM32H742/H743/H753/H750 Reference Manual](https://www.st.com/resource/en/reference_manual/rm0433-stm32h742-stm32h743-753-and-stm32h750-value-line-advanced-armbased-32bit-mcus-stmicroelectronics.pdf)
- [STM32 documentation library](https://www.st.com/en/microcontrollers-microprocessors/stm32-32-bit-arm-cortex-mcus/documentation.html)

