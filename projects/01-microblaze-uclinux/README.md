# Porting uClinux to MicroBlaze on Spartan-3E XC3S500E

For my master’s thesis, I implemented a MicroBlaze soft processor on the Xilinx Spartan-3E XC3S500E Starter Kit and ported uClinux to that system.

## Hardware platform

The FPGA implements the processor and its peripheral controllers. The starter kit provides 64 MiB of external DDR SDRAM on a 16-bit interface and a 50 MHz board oscillator.

[Board architecture and specifications](../../development-boards/spartan3e/#board-level-architecture) · [Xilinx Starter Kit User Guide (UG230)](https://docs.amd.com/v/u/en-US/ug230)

## System configuration

The board diagram documents the hardware available on the kit. The exact MicroBlaze clock, peripheral bus and kernel configuration remain unverified.
