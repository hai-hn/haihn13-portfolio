# MicroBlaze — FPGA Soft-Core Processor

[Processor and SoC architecture](../../)

## Engineering context

Academic research — porting uClinux to a MicroBlaze-based system on Spartan-3E for an embedded IP PBX. The historical project used the original MicroBlaze architecture, not MicroBlaze V.

[Master's thesis project](../../../../projects/01-microblaze-uclinux/) · [Spartan-3E starter kit](../../../../development-boards/spartan3e/)

## Architecture

<p align="center">
  <img src="microblaze-architecture.svg" alt="Conceptual MicroBlaze AXI-based architecture" width="650">
</p>

*Modern AXI-based reference architecture, not a reconstruction of the historical thesis hardware.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| CPU | Configurable RISC soft processor synthesized into FPGA fabric; separate instruction and data paths. |
| Execution | Configurable pipeline, register file, ALU and optional arithmetic units. |
| Local memory | LMB interfaces provide access to local block RAM for code/data. |
| External memory | AXI memory-mapped interfaces can connect a memory controller and peripherals; older designs may use OPB or PLB. |
| Cache and memory management | Optional cache and MMU features depend on the selected configuration. |
| Interrupt / debug | Interrupt controller, processor debug interface and software-visible address map. |

## Integration considerations

- The original EDK/XPS bus configuration, memory map, boot medium and peripheral list must be confirmed from the thesis archive before publishing implementation details.
- Hardware platform configuration and embedded software must agree on addresses, interrupt IDs, memory placement and startup code.
- uClinux targets systems without a conventional virtual-memory MMU; the exact historical kernel configuration remains to be verified.

## Manufacturer references

- [AMD UG984 — MicroBlaze Processor Reference Guide](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/Overview)
- [AMD UG984 — MicroBlaze I/O Overview](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/MicroBlaze-I/O-Overview)

