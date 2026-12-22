# MicroBlaze — FPGA Soft-Core Processor

[Processor and SoC architecture](../../) · [MicroBlaze V (RISC-V)](../microblaze-v/)

## Engineering experience

For my master's thesis, I implemented a MicroBlaze-based embedded processor system on the Xilinx Spartan-3E XC3S500E Starter Kit and ported uClinux to the platform for an embedded IP PBX application.

This work involved FPGA-based processor-system integration, embedded software bring-up and hardware/software co-design. The original platform used classic MicroBlaze; it did not use MicroBlaze V or the modern Vivado/Vitis AXI development flow.

[Master's thesis project](../../../../projects/01-microblaze-uclinux/) · [Spartan-3E Starter Kit](../../../../development-boards/spartan3e/)

## Processor architecture

MicroBlaze is a configurable RISC processor implemented in FPGA programmable logic. Instead of a fixed system-on-chip with a predetermined set of peripherals, the designer selects the processor configuration, memory architecture, interconnect and I/O subsystem according to the application.

<p align="center">
  <img src="microblaze-architecture.svg" alt="MicroBlaze processor subsystem with instruction and data local memory, AXI interconnect, DDR and interrupt/debug resources" width="650">
</p>

*Conceptual modern AXI-based reference design. This diagram is not the original Spartan-3E thesis hardware.*

| Component | Function |
|---|---|
| Processor core | Configurable pipeline, general-purpose registers, ALU and optional arithmetic units. |
| Harvard memory architecture | Independent instruction and data interfaces enable separate instruction fetch and data access. |
| ILMB / DLMB | Instruction and data Local Memory Bus connections to on-chip BRAM through local memory controllers. |
| Cache | Optional instruction and data caches reduce external memory access overhead. |
| Memory management | Configuration-dependent memory protection and optional MMU for virtual-address translation. |
| System interconnect | AXI in modern systems; historical EDK designs used OPB or PLB according to the generation and configuration. |
| Interrupts | An interrupt controller can aggregate peripheral interrupt sources and signal the processor. |
| Debug | MicroBlaze Debug Module (MDM) and JTAG enable processor debug and software bring-up. |

## Memory and peripheral architecture

A MicroBlaze subsystem is assembled from hardware IP blocks with a software-visible address map.

- **Local memory:** BRAM for low-latency code, data and small standalone programs.
- **External memory:** A memory controller connects the processor system to external SDRAM/DDR. The controller and physical memory interface depend on the FPGA and board.
- **Memory-mapped peripherals:** UART, GPIO, timers, interrupt controllers and custom RTL peripherals are exposed at assigned addresses.
- **Streaming and DMA:** Optional system IP can move data independently of CPU load/store operations when the application requires it.

The hardware address map, linker script, BSP, kernel configuration and peripheral drivers must describe the same platform. A processor can access instructions and data through different interfaces while both local-memory paths may connect to a shared dual-port BRAM.

## Historical Spartan-3E development platform

| Item | Platform / context |
|---|---|
| FPGA | Xilinx Spartan-3E XC3S500E |
| Processor | Classic MicroBlaze soft-core |
| Board memory | 64 MiB DDR SDRAM (board capacity, not verified thesis allocation) |
| Tool generation | Xilinx ISE / EDK / XPS |
| Operating system | uClinux |
| Academic application | Embedded IP PBX |

The original thesis hardware archive is still required to confirm the actual bus topology, selected MicroBlaze configuration, memory map, boot medium and peripheral assignments.

A separate 2006 MicroBlaze Development Workshop for the same XC3S500E device provides a documented example of ILMB/DLMB, 32 KiB local BRAM and OPB-connected peripherals. This workshop runs a standalone application and must not be presented as the original thesis implementation.

[Documented workshop architecture and address map](../../../../projects/01-microblaze-uclinux/hardware/) · [Workshop labs](../../../../projects/01-microblaze-uclinux/)

## Embedded Linux integration

uClinux was designed for embedded systems without conventional paged virtual-memory support. It enabled Linux-based applications on constrained processor configurations. The operating system still requires suitable memory, timer, interrupt and I/O support, and the exact historical kernel configuration must be verified.

A typical hardware/software bring-up sequence is:

1. Configure MicroBlaze, clock/reset, local and external memory and required peripheral controllers.
2. Build the FPGA hardware platform and validate the processor address map.
3. Prepare the target toolchain, platform-specific software configuration and kernel.
4. Build the kernel and root filesystem, and load them using a boot mechanism supported by the platform.
5. Validate the serial console, memory access, interrupt/timer operation and necessary peripheral drivers.
6. Bring up the embedded application and isolate hardware, kernel and application faults.

This is a reference integration sequence, not a claim that the historical thesis used every specific step or boot artifact.

## Classic MicroBlaze and MicroBlaze V

| | Classic MicroBlaze | MicroBlaze V |
|---|---|---|
| ISA | MicroBlaze ISA | RISC-V ISA |
| Implementation | Configurable FPGA soft-core | Configurable FPGA soft-core |
| Historical context | Spartan-3E / ISE / EDK; modern AXI implementations also exist | Modern Vivado/Vitis |
| Portfolio context | Completed academic research and uClinux porting | Planned RISC-V research and teaching extension |

For the RISC-V architecture and proposed ARM + RISC-V system, see [MicroBlaze V](../microblaze-v/).

## Manufacturer references

- [AMD UG984 — MicroBlaze Processor Reference Guide](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/Overview)
- [AMD UG984 — MicroBlaze I/O Overview](https://docs.amd.com/r/en-US/ug984-vivado-microblaze-ref/MicroBlaze-I/O-Overview)
- [Xilinx UG230 — Spartan-3E FPGA Starter Kit User Guide](https://docs.amd.com/v/u/en-US/ug230)
