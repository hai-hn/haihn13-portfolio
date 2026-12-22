# TI AM335x Sitara — ARM Embedded Application Processor

[Processor and SoC architecture](../../)

## Engineering context

I designed an AM335x core board for SunOcean's PowerPBX platform after development with BeagleBone Black. This followed experience with the Blackfin/uClinux PBX architecture.

[PowerPBX core board](../../../../pcb-design/powerpbx-am335x-coreboard/) · [BeagleBone Black](../../../../development-boards/beaglebone-black/)

## Architecture

<p align="center">
  <img src="am335x-architecture.svg" alt="Logical AM335x application processor organization" width="650">
</p>

*Reference view based on AM3358; actual board routing and peripheral use depend on the project.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| CPU | Arm Cortex-A8 application processor with cache and MMU suitable for embedded Linux. |
| Memory | External DDR controller and internal memory resources; board-specific PMIC and boot configuration. |
| Interconnect | L3/L4 interconnect connects CPU, memory and peripheral subsystems. |
| PRU-ICSS | Programmable real-time processing subsystem for supported timing-sensitive applications; not a claim of use in PowerPBX. |
| Peripherals | McASP, SPI, I2C, UART, GPIO, Ethernet and storage interfaces depending on part and pin multiplexing. |
| DMA / interrupts | EDMA and interrupt resources support data movement and event handling. |

## Integration considerations

- The move to an application processor with an MMU supports a conventional Linux software environment; exact historical migration details remain in project documentation.
- Validate DDR routing, power sequencing, boot straps and pin multiplexing when moving from reference board to custom core board.
- For audio interfaces, verify clock/frame timing, buffer sizes and software-driver behavior; do not infer specific peripheral assignments from the processor reference.

## Manufacturer references

- [TI AM3358 product information](https://www.ti.com/product/AM3358)
- [TI AM335x Technical Reference Manual](https://www.ti.com/lit/ug/spruh73q/spruh73q.pdf)

