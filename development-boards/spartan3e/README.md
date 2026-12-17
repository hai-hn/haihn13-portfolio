# Xilinx Spartan-3E FPGA Starter Kit

## Overview

A legacy FPGA development platform used in my master's thesis for MicroBlaze-based embedded system development and uClinux porting.

## Board photograph — Spartan-3E 1600E variant

![Digilent Spartan-3E 1600E MicroBlaze Development Kit](https://digilent.com/reference/_media/spartan-3e_1600/s3e1600_p_l.jpg)

*Photo source: [Digilent](https://digilent.com/reference/_detail/spartan-3e_1600/s3e1600_p_l.jpg?id=spartan-3e_1600%3Aspartan-3e_1600). This is the XC3S1600E edition documented in [UG257](https://digilent.com/reference/_media/spartan-3e_1600/spartan-3e_1600_ug.pdf), not the XC3S500E Starter Kit described by UG230 below. The exact board edition used in the thesis remains to be confirmed.*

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

## Board-level architecture

```mermaid
flowchart LR
    CLOCK["50 MHz oscillator"] --> FPGA["Spartan-3E FPGA<br/>XC3S500E"]
    JTAG["USB JTAG"] --> FPGA
    CFG["Configuration PROM / CPLD"] --- FPGA
    FPGA <--> DDR["64 MiB DDR SDRAM"]
    FPGA <--> NOR["16 MiB NOR flash"]
    FPGA <--> SPI["2 MiB SPI flash"]
    FPGA <--> ETH["10/100 Ethernet PHY"]
    FPGA <--> UART["RS-232"]
    FPGA <--> IO["LCD / VGA / GPIO / Expansion"]
```

The Ethernet MAC must be implemented in the FPGA to communicate with the on-board PHY. The MicroBlaze processor and its memory and peripheral controllers are configurable soft IP, not hard CPU blocks on the device.

## Project experience

- FPGA-based embedded processor system using MicroBlaze.
- uClinux porting on the Spartan-3E platform as part of my master's thesis.
- Hardware/software integration for an embedded application.

[Related project: MicroBlaze Embedded Linux](../../projects/01-microblaze-uclinux/)

## Development environment

The original platform belongs to the Xilinx ISE/EDK generation. Historical MicroBlaze systems could use LMB and OPB/PLB-based peripherals, depending on the EDK version and configuration. The board should not be confused with current Vivado AXI-based MicroBlaze platforms. The exact thesis bus configuration is pending confirmation from the original project files.

## Reference

- [AMD/Xilinx — Spartan-3E FPGA Starter Kit Board User Guide (UG230, v1.2)](https://docs.amd.com/v/u/en-US/ug230), Chapter 1 and Chapters 13–14.
