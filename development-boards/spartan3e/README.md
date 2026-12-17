# Xilinx Spartan-3E FPGA Starter Kit

## Overview

<a href="https://digilent.com/reference/_detail/spartan-3e_1600/s3e1600_p_l.jpg?id=spartan-3e_1600%3Aspartan-3e_1600"><img align="left" src="https://digilent.com/reference/_media/spartan-3e_1600/s3e1600_p_l.jpg" alt="Digilent Spartan-3E 1600E board" width="300" hspace="16"></a>

**Spartan-3E XC3S500E · Master’s thesis platform**

I used the XC3S500E Starter Kit to implement a MicroBlaze system and port uClinux for my master’s thesis.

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

## Component datasheets and references

| Component / Part number | Board function | Datasheet / Reference |
| --- | --- | --- |
| Xilinx XC3S500E | Main FPGA | [AMD DS312 — Spartan-3E family](https://docs.amd.com/api/khub/documents/2Q1ujx53XGev4neIVdL3hw/content) |
| Xilinx XCF04S | 4 Mbit configuration PROM | [AMD DS123 — Platform Flash](https://docs.amd.com/v/u/en-US/ds123) |
| Xilinx XC2C64A | Configuration CPLD | [AMD DS311 — CoolRunner-II](https://docs.amd.com/v/u/en-US/ds311) |
| Micron MT46V32M16 | 64 MiB DDR SDRAM | [Micron 512 Mb DDR datasheet (DigiKey archive)](https://media.digikey.com/pdf/Data%20Sheets/Micron%20Technology%20Inc%20PDFs/MT46V128M4%2C_64M8%2C_32M16.pdf) |
| Intel StrataFlash J3 | 16 MiB parallel NOR flash | [Intel J3 series datasheet (DigiKey archive)](https://media.digikey.com/pdf/Data%20Sheets/Intel%20PDFs/28F128J3%2C%20256J3%2C%20320J3%2C%20640J3.pdf) |
| STMicroelectronics M25P16 | 2 MiB SPI flash | [ST M25P16 datasheet (DigiKey archive)](https://media.digikey.com/pdf/Data%20Sheets/ST%20Microelectronics%20PDFS/M25P16.pdf) |
| SMSC LAN83C185 | 10/100 Ethernet PHY | [Microchip / SMSC datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/83c185.pdf) |
| MAX3232 | Dual RS-232 transceiver | [Analog Devices / Maxim datasheet and product information](https://www.analog.com/en/products/max3232.html) · [TI reference](https://www.ti.com/product/MAX3232) |
| Texas Instruments TPS75003 (IC7) | FPGA triple-output power regulator | [TI TPS75003 datasheet](https://www.ti.com/lit/ds/symlink/tps75003.pdf) |
| Linear Technology LTC3412 (IC8) | DDR buck regulator | [Analog Devices LTC3412 datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/3412fc.pdf) |
| Auxiliary 1.8 V regulator (IC9) | USB–JTAG and CPLD supply | [UG230 — Voltage Regulators](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=140) |
| Resistor divider | DDR / FPGA 1.25 V reference | [UG230 — DDR SDRAM interface](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=105) |
| 50 MHz oscillator | FPGA system clock | [UG230 — Clock Sources](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=22) |
| Embedded USB–JTAG | Programming and debug | [UG230 — USB programming](https://docs.amd.com/api/khub/documents/i9UMJ_HB4ZrxxAQtrVxSww/content#page=29) |
| Character LCD, VGA, PS/2, GPIO, expansion | User interfaces and expansion | [UG230 — Board interfaces and schematics](https://docs.amd.com/v/u/en-US/ug230) |
| Linear Technology LTC1407A-1 | On-board ADC | [Analog Devices LTC1407A-1 datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/14071fb.pdf) |
| Linear Technology LTC6912 | Programmable analog pre-amplifier | [Analog Devices LTC6912 datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/6912fa.pdf) |
| Linear Technology LTC2624 | Four-channel DAC | [Analog Devices LTC2624 family datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/2604fd.pdf) |

The analog capture and DAC devices are listed for completeness (UG230, Chapters 9–10 and Appendix A). Links identify the device or family documentation, not a verified board BOM or ordering suffix. Legacy memory datasheets are manufacturer documents hosted by DigiKey. Where the exact device is unidentified, the board manual is provided instead of a guessed datasheet.

## Project experience

- FPGA-based embedded processor system using MicroBlaze.
- uClinux porting on the Spartan-3E platform as part of my master's thesis.
- Hardware/software integration for an embedded application.

[Related project: MicroBlaze Embedded Linux](../../projects/01-microblaze-uclinux/)

## Development environment

The original platform belongs to the Xilinx ISE/EDK generation. Historical MicroBlaze systems could use LMB and OPB/PLB-based peripherals, depending on the EDK version and configuration. The board should not be confused with current Vivado AXI-based MicroBlaze platforms. The exact thesis bus configuration is pending confirmation from the original project files.

## Reference

- [AMD/Xilinx — Spartan-3E FPGA Starter Kit Board User Guide (UG230, v1.2)](https://docs.amd.com/v/u/en-US/ug230), Chapter 1 and Chapters 13–14.
