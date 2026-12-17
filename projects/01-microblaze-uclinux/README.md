# Porting uClinux to MicroBlaze on Spartan-3E XC3S500E

For my master’s thesis, I implemented a MicroBlaze soft processor on the Xilinx Spartan-3E XC3S500E Starter Kit and ported uClinux to that system.

## Hardware platform

The FPGA implements the processor and its peripheral controllers. The starter kit provides 64 MiB of external DDR SDRAM on a 16-bit interface and a 50 MHz board oscillator.

[Board architecture and specifications](../../development-boards/spartan3e/#board-level-architecture) · [Xilinx Starter Kit User Guide (UG230)](https://docs.amd.com/v/u/en-US/ug230)

## Companion labs on the XC3S500E

The March 2006 Avnet MicroBlaze Development Workshop targets the same FPGA as my thesis. The workshop runs standalone applications. Its OPB configuration documents the lab hardware only. The original thesis bus configuration remains unconfirmed.

1. [Build a MicroBlaze system and drive the LCD](labs/01-microblaze-system-design/)
2. [Integrate an OPB memory controller and test readback](labs/02-custom-ip-integration/)

[Hardware diagram and address map](hardware/) · [Workshop sources and slide guide](slides/)

## MicroBlaze slides

[MicroBlaze architecture and development flow (20 slides, PDF)](slides/MicroBlaze-Selected-Slides.pdf)

Selected from *Xilinx Solutions for Embedded MCU developers* by Chan Hung Dam, Avnet. The Spartan-6, AXI and PetaLinux examples illustrate other configurations. My thesis used the Spartan-3E XC3S500E and uClinux.

| Slides | Topic | Original pages |
|---|---|---|
| 1–7 | Processor architecture, memory and interconnect | 14–18, 22–23 |
| 8–9 | Spartan-6 networking example | 27–28 |
| 10–13 | ISE tools and MicroBlaze IoT examples | 35–38 |
| 14–20 | Hardware and software development with EDK and XPS | 40, 45–50 |

## Reference documents

These guides cover MicroBlaze development and debugging. Their example configurations are independent of the thesis hardware.

- [Creating a Simple uClinux Ready MicroBlaze Design](references/uClinux_ready_Microblaze_design.pdf) — Jason Wu, Irfan Syed and John Williams, v1.05a, 2006.
- [Debugging User Applications in MicroBlaze uClinux](references/mb-uclinux-gdb-userguide.pdf) — John Williams, PetaLogix, 2005.
- [Debugging Multithreaded Applications in MicroBlaze uClinux](references/mb-uclinux-threaded-debugging.pdf) — John Williams, PetaLogix, 2006.
