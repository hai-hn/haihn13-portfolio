# MicroBlaze

## Experience

Academic research — Spartan-3E, MicroBlaze and uClinux for an embedded IP PBX system.

[MicroBlaze Embedded Linux](../../../../projects/01-microblaze-uclinux/) · [Spartan-3E board](../../../../development-boards/spartan3e/)

## System architecture

![MicroBlaze FPGA-based SoC architecture](microblaze-architecture.svg)

*Original simplified reference diagram for a modern AXI-based MicroBlaze system, not the verified Spartan-3E thesis design. Specific interfaces and optional IP depend on configuration.*

## Architecture summary

| Component | Function |
| --- | --- |
| Soft processor | Configurable CPU synthesized into FPGA resources, unlike a fixed hard processor. |
| Harvard architecture | Separate instruction and data access paths. |
| Pipeline and execution | Instruction execution through a configurable pipeline, register file and ALU. |
| Cache and MMU | Optional memory acceleration and address translation, depending on core configuration. |
| LMB | Low-latency access to local BRAM through instruction and data interfaces. |
| AXI | Memory-mapped access to external memory, standard peripherals and custom RTL IP; older systems may use OPB or PLB. |
| Interrupt and debug | Interrupt handling through an interrupt controller; MDM provides processor debugging. |
| Embedded software | BSP, memory map, drivers, boot flow and uClinux/Linux integration. |

## Historical project

The Spartan-3E/uClinux thesis demonstrates FPGA-based processor-system integration and hardware/software co-design. The original FPGA part, EDK/XPS configuration, OPB/PLB bus selection, memory map, peripheral list and boot medium remain to be confirmed from the original project. The modern AXI diagram above must not be presented as the historical implementation.

## Manufacturer references

- [AMD UG984 — MicroBlaze Processor Reference Guide: Overview](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/Overview?tocId=YtiQvU5Mg_qrVGFKdbbySw)
- [AMD UG984 — MicroBlaze I/O Overview](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/MicroBlaze-I/O-Overview)
