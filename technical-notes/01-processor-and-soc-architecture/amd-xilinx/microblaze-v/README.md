# MicroBlaze V — RISC-V Soft-Core Processor

[Processor and SoC architecture](../../)

## Engineering context

Planned technical study and teaching extension. MicroBlaze V is distinct from the classic MicroBlaze used in my earlier Spartan-3E research. No completed MicroBlaze V implementation is claimed.

[Zynq SoC curriculum — Module 10](../../../../teaching/05-zynq-embedded/) · [EZ-ZYNQ7](../../../../development-boards/ez-zynq7/)

## Architecture

<p align="center">
  <img src="../../../../teaching/05-zynq-embedded/images/zynq-microblaze-v-architecture.svg" alt="Zynq Arm PS with MicroBlaze V RISC-V processor in PL" width="650">
</p>

*Proposed heterogeneous architecture, subject to tool and device support.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| ISA | RISC-V configurable RV32I and RV64I base ISA with optional extensions. |
| Execution | Parameterizable pipeline and arithmetic functionality; core configuration trades resource use for performance. |
| Memory | Local BRAM and memory-mapped AXI interfaces; optional caches and supervisor-mode MMU in supported configurations. |
| Peripherals | AXI UART, GPIO, timer and interrupt resources as required by the system. |
| Software | Vivado platform design, Vitis software development and compatible RISC-V toolchain. |
| PS/PL integration | A separate Arm application processor may communicate with the PL soft processor through explicitly integrated registers, interrupts or shared memory. |

## Integration considerations

- Start with a BRAM-based standalone application, then add peripherals and verify address maps and interrupts.
- Compare implementation results with classic MicroBlaze using matched clock and workload assumptions.
- Linux is an advanced option requiring a supported core configuration, memory subsystem and compatible boot/software stack; verify all prerequisites before attempting bring-up.

## Manufacturer references

- [AMD MicroBlaze V product overview](https://www.amd.com/en/products/software/adaptive-socs-and-fpgas/microblaze-v.html)
- [AMD UG1629 — MicroBlaze V Processor Reference Guide](https://docs.amd.com/r/en-US/ug1629-microblaze-v-user-guide)

