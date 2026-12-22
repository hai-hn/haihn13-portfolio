# Zynq-7000 — ARM and FPGA SoC

[Processor and SoC architecture](../../)

## Engineering context

FPGA SoC development, embedded software training and hardware/software integration on Zynq platforms. My planned Zynq PBX hardware is a separate proposal, not a completed commercial Zynq product.

[EZ-ZYNQ7](../../../../development-boards/ez-zynq7/) · [MicroZed 7010](../../../../development-boards/microzed/) · [Zynq PBX](../../../../projects/02-zynq-pbx/) · [SoC curriculum](../../../../teaching/05-zynq-embedded/)

## Architecture

<p align="center">
  <img src="zynq-7000-architecture.svg" alt="Conceptual Zynq-7000 processing system and programmable logic" width="650">
</p>

*Logical integration view; processor count and peripheral availability depend on the device.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| Application processors | Arm Cortex-A9 processing system with L1 caches, shared L2 cache and SCU for applicable configurations. |
| Memory | On-chip memory (OCM), DDR controller and external DDR; MMU and cache attributes affect software access. |
| PS-to-PL control | PS master GP AXI ports can initiate memory-mapped accesses to PL IP registers. |
| PL-to-PS memory | HP AXI ports support high-bandwidth non-coherent access; ACP supports coherent access through the SCU when configured appropriately. |
| Peripheral subsystem | MIO/EMIO, UART, SPI, I2C, Ethernet, SD and GPIO where supported. |
| Interrupt and clocking | GIC, PL interrupt inputs, PS-generated fabric clocks and resets. |
| Programmable logic | Custom RTL, soft processor, AXI DMA, BRAM and streaming pipeline integration. |

## Integration considerations

- Use AXI4-Lite for control and AXI4/AXI4-Stream plus DMA for bulk transfers when appropriate.
- For non-coherent DMA, handle buffer cache ownership and synchronization through the appropriate software APIs.
- Review the address map, clock/reset dependencies, CDC paths and interrupt routing before hardware/software bring-up.
- Verify boot configuration, DDR initialization, bitstream and matched XSA/software artifacts.

## Manufacturer references

- [AMD UG585 — System diagram](https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM/System-Diagram)
- [AMD UG585 — System-level view](https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM/System-Level-View)

