# Porting uClinux to MicroBlaze on Spartan-3E XC3S500E

For my master’s thesis, I implemented a MicroBlaze soft processor on the Xilinx Spartan-3E XC3S500E Starter Kit and ported uClinux to that system.

## Hardware platform

The FPGA implements the processor and its peripheral controllers. The starter kit provides 64 MiB of external DDR SDRAM on a 16-bit interface and a 50 MHz board oscillator.

[Board architecture and specifications](../../development-boards/spartan3e/#board-level-architecture) · [Xilinx Starter Kit User Guide (UG230)](https://docs.amd.com/v/u/en-US/ug230)

## Reference documents

These guides cover MicroBlaze development and debugging. Their example configurations are independent of the thesis hardware.

- [Creating a Simple uClinux Ready MicroBlaze Design](references/uClinux_ready_Microblaze_design.pdf) — Jason Wu, Irfan Syed and John Williams, v1.05a, 2006.
- [Debugging User Applications in MicroBlaze uClinux](references/mb-uclinux-gdb-userguide.pdf) — John Williams, PetaLogix, 2005.
- [Debugging Multithreaded Applications in MicroBlaze uClinux](references/mb-uclinux-threaded-debugging.pdf) — John Williams, PetaLogix, 2006.
