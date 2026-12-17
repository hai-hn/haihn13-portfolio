# Xilinx Spartan-3E FPGA Starter Kit

## Overview

<a href="https://digilent.com/reference/_detail/spartan-3e_1600/s3e1600_p_l.jpg?id=spartan-3e_1600%3Aspartan-3e_1600"><img align="left" src="https://digilent.com/reference/_media/spartan-3e_1600/s3e1600_p_l.jpg" alt="Digilent Spartan-3E 1600E board" width="300" hspace="16"></a>

**Spartan-3E FPGA Development Platform**

Used in my master's thesis for MicroBlaze-based embedded system development and uClinux porting.

Photo: Digilent XC3S1600E variant (UG257); specifications below refer to the XC3S500E Starter Kit (UG230).

<br clear="all">

## Hardware specifications

| Component | Specification |
|---|---|
| FPGA | Spartan-3E XC3S500E, 320-pin FBGA |
| Logic capacity | More than 10,000 logic cells |
| External RAM | 64 MiB DDR SDRAM, 16-bit interface |
| Parallel flash | 16 MiB NOR flash |
| Serial flash | 2 MiB SPI flash |
| Configuration | 4 Mbit Platform Flash; XC2C64A CPLD |
| Clock | 50 MHz oscillator |
| Connectivity | 10/100 Mbps Ethernet PHY, two RS-232 ports |
| User I/O | VGA, LCD, PS/2, LEDs, switches, buttons |
| Expansion | Hirose FX2 and three 6-pin expansion headers |
| Programming and debug | On-board USB JTAG |
| Power input | 5 V DC; TPS75003, LTC3412 and auxiliary 1.8 V regulator |

## Board-level architecture

![Spartan-3E FPGA Starter Kit board architecture](spartan3e-board-architecture.svg)

*Original functional block diagram based on [UG230](https://docs.amd.com/v/u/en-US/ug230), Chapters 3–8, 11–14 and Appendix A (Voltage Regulators). The memory part descriptions follow the documented XC3S500E Starter Kit capacity; this is not a pin-level schematic.*

The Ethernet MAC must be implemented in the FPGA to communicate with the on-board PHY. The MicroBlaze processor and its memory and peripheral controllers are configurable soft IP, not hard CPU blocks on the device.

## Power supply architecture

| Device | Output | Supply domain |
| --- | --- | --- |
| IC7 — TI TPS75003 | 1.2 V | FPGA VCCINT (core) |
| IC7 — TI TPS75003 | 2.5 V | FPGA VCCAUX (auxiliary) |
| IC7 — TI TPS75003 | 3.3 V | FPGA VCCO banks 0–2 and other board components |
| IC8 — Linear Technology LTC3412 | 2.5 V | DDR SDRAM VDD/VDDQ and FPGA VCCO bank 3 |
| Resistor divider | 1.25 V | FPGA and DDR SDRAM VREF (reference, not a power rail) |
| IC9 — auxiliary regulator | 1.8 V | Embedded USB–JTAG circuitry and CPLD VCCINT |

The board uses a 5 V DC input. IC7 is a single triple-output regulator, while IC8 provides a separate DDR supply. JP6 and JP7 allow measurement of VCCAUX and VCCINT current. The exact IC9 ordering code is not stated here because it could not be reliably identified from the available schematic.

**Board bring-up checks:** verify each rail against its specification, check the DDR reference voltage and FPGA I/O bank voltage, inspect ripple and decoupling, then validate clock, configuration and JTAG. Consult the board schematic and device data sheets for measurement procedures and limits.

Reference: [UG230, Appendix A — Voltage Regulators and schematic sheet 5](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=140), and [Chapter 13 — DDR SDRAM](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=105).

## Project experience

- FPGA-based embedded processor system using MicroBlaze.
- uClinux porting on the Spartan-3E platform as part of my master's thesis.
- Hardware/software integration for an embedded application.

[Related project: MicroBlaze Embedded Linux](../../projects/01-microblaze-uclinux/)

## Development environment

The original platform belongs to the Xilinx ISE/EDK generation. Historical MicroBlaze systems could use LMB and OPB/PLB-based peripherals, depending on the EDK version and configuration. The board should not be confused with current Vivado AXI-based MicroBlaze platforms. The exact thesis bus configuration is pending confirmation from the original project files.

## Reference

- [AMD/Xilinx — Spartan-3E FPGA Starter Kit Board User Guide (UG230, v1.2)](https://docs.amd.com/v/u/en-US/ug230), Chapter 1 and Chapters 13–14.
