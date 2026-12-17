# EZ-ZYNQ7 — FPGA & SoC Training Platform

## Overview

<a href="images/ez-zynq7.jpg"><img align="left" src="images/ez-zynq7.jpg" alt="EZ-ZYNQ7 with the expansion board on the left and EBAZ4205 on the right" width="420" hspace="16"></a>

**EZ-ZYNQ7 — EBAZ4205 Main Board + Expansion Daughter Board**

EZ-ZYNQ7 is available in two versions, **Zynq-7010** and **Zynq-7020**. Both pair the main board with an expansion daughter board providing 18-pin I/O for IoT devices, HDMI, UART, two push buttons and two LEDs. The platform is used for FPGA and SoC teaching, ARM/FPGA development, embedded Linux and hands-on hardware/software integration.

<br clear="all">

## Hardware interfaces

![EZ-ZYNQ7 Zynq-7010 / Zynq-7020 hardware map showing the 18-pin I/O header, two buttons, LEDs D2 and D3, UART bridge, Micro-USB, HDMI, Ethernet, UART header, S2, S3, microSD, PWM I/O and JTAG](images/ez-zynq7-interfaces.jpg)

This AI-edited illustration shows the expansion board on the left and the EBAZ4205 on the right. The two MIO buttons beside the UART header are S2 (upper) and S3 (lower). The PWM I/O callout covers both white connectors below the microSD slot. On the photographed board, the upper connector reads J5 and the lower reads J3. Both list GND, VCC, SPEED and PWM. The 18-pin header includes power and ground.

## Main board — EBAZ4205

### Hardware specifications (Zynq-7010 reference board)

| Component | Specification |
|---|---|
| SoC | XC7Z010-1CLG400I (U31 in published schematic) |
| Processing system (PS) | Dual ARM Cortex-A9, nominal 667 MHz configuration |
| Programmable logic (PL) | 28K logic cells, 17,600 LUTs, 35,200 flip-flops, 60 × 36 Kbit BRAM, 80 DSP slices |
| DDR3 memory | 256 MiB, 16-bit bus; Etron EM6GD16EWKG-12H (U66) in schematic |
| NAND flash | 128 MiB, 8-bit; Winbond W29N01HVSINA (U12) in schematic |
| Ethernet | IC Plus IP101GA (U24), 10/100 Mbps, MII through PL I/O |
| Boot | NAND by default; microSD footprint and boot-mode resistor option |
| Debug | UART (J7), JTAG (J8); headers may be unpopulated |
| Expansion | DATA1 / DATA2 / DATA3, PWM I/O connectors, user LEDs |
| Clock | 33.333 MHz PS reference; PHY uses 25 MHz reference (population varies) |
| Power | On-board switching regulators, DDR termination and reset supervisor |

Component population can vary between board revisions; part numbers above refer to the published schematic rather than inspection of a specific unit.

### Main board PCB layout

[![EBAZ4205 PCB routing with three expansion headers along the lower edge](images/ebaz4205-pcb-layout.webp)](images/ebaz4205-pcb-layout.webp)

## Board-level architecture

![EBAZ4205 Zynq-7010 board architecture](ebaz4205-board-architecture.svg)

The PS hosts ARM processors, DDR controller and system peripherals. The PL implements custom RTL and exposes the board's Ethernet PHY and expansion signals. PS Ethernet GEM can reach the external MII PHY through EMIO and the appropriate PL interface logic. The AXI interfaces support PS-controlled peripherals and PL access to PS memory.

## Power supply architecture

| Device / circuit | Function |
|---|---|
| U22 / U26 / U27 / U28 — J37I | Switching regulator stages; schematic uses J37I as the device marking, full manufacturer part number not verified |
| Nominal 1.0 V rail | Zynq PS/PL core supplies |
| 1.8 V rail | Auxiliary and applicable I/O supplies |
| 1.5 V rail | DDR3 supply |
| 3.3 V rail | Board I/O and peripheral supply |
| TPS51200 (U72) | DDR termination regulator; nominal VTT = 0.75 V for 1.5 V DDR3 |
| SGM706 (U65) | Supply monitoring and processor reset supervision |
| D24 | Optional input-path diode; population varies |

The community schematic labels test points TP1 (3V3), TP2 (VDD_1V5), TP3 (1V8), and TP4 (1V9, label requires verification against actual core rail). Nominal Zynq voltages are specified in DS187; verify the physical board, rail mapping and input connector before applying power.

## Component datasheets and references

| Part / interface | Function | Datasheet / reference |
|---|---|---|
| XC7Z010 / XC7Z020 | Zynq-7000 SoC | [AMD DS190](https://www.amd.com/content/dam/xilinx/support/documents/data_sheets/ds190-Zynq-7000-Overview.pdf) |
| Zynq PS / PL | Architecture, AXI, MIO, EMIO and boot | [AMD UG585](https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM) |
| Zynq supply rails | Electrical specifications | [AMD DS187](https://docs.amd.com/v/u/en-US/ds187-XC7Z010-XC7Z020-Data-Sheet) |
| EM6GD16EWKG-12H | DDR3 SDRAM | [Memory schematic sheet](https://github.com/xjtuecho/EBAZ4205/blob/master/HW/ebaz4205/kicad/Mem_Zynq.kicad_sch) |
| W29N01HVSINA | 1 Gbit NAND flash | [Winbond W29N01HV datasheet (archive)](https://datasheet.lcsc.com/datasheet/pdf/113f3d51eeb7d661966d37c472e88933.pdf?productCode=C2641201) |
| IP101GA | Fast Ethernet PHY | [IC Plus IP101G datasheet (archive)](https://datasheet.lcsc.com/lcsc/1912111437_IC-Plus-IP101GA_C336124.pdf) |
| J37I | Switching regulator marking | [Power schematic](https://github.com/xjtuecho/EBAZ4205/blob/master/HW/ebaz4205/kicad/ebaz4205.kicad_sch) |
| TPS51200 | DDR termination | [Texas Instruments datasheet](https://www.ti.com/lit/ds/symlink/tps51200.pdf) |
| SGM706 | Reset supervisor | [SG Micro datasheet](https://www.sg-micro.com/product/SGM706) |
| Board interfaces | Connector pinouts and component placement | [EBAZ4205 schematic PDF](https://github.com/xjtuecho/EBAZ4205/blob/master/HW/ebaz4205/EBAZ4205-SCH.pdf) |

## Development environment

- Vivado: Zynq processing system configuration, AXI IP integration, RTL synthesis, implementation and bitstream generation.
- Vitis: bare-metal software and board bring-up.
- Embedded Linux: FSBL, U-Boot, kernel, device tree and root filesystem; Buildroot or PetaLinux.

## Expansion daughter board

The EZ-ZYNQ7 expansion daughter board provides a convenient platform for connecting external IoT devices, HDMI displays and UART serial devices during FPGA and SoC training.

![EBAZ4205 expansion daughter board architecture](ebaz4205-extension-board.svg)

| Interface | Function |
|---|---|
| 18-pin I/O expansion header | Connect external IoT modules and digital peripherals |
| HDMI | Digital video output to an external display |
| UART | Serial communication with a host or external module |
| 2 push buttons | User inputs for the FPGA design |
| 2 LEDs (D2 and D3) | Visual indicators for FPGA output signals |

The diagram shows the functional interfaces of the training setup. Connector pin assignments, I/O voltage levels, HDMI circuitry and UART electrical interface depend on the actual daughter board design and are not specified here.


## Teaching & hands-on labs

[EZ-ZYNQ7 research labs](../../projects/03-ez-zynq7-labs/) — Explore the planned RTL, ILA, HDMI and Vitis experiments and their acceptance criteria.

The EZ-ZYNQ7 is used as a platform for FPGA and SoC teaching. The following are suitable lab topics for this platform:

| Lab topic | Technical focus |
|---|---|
| RTL design | Verilog, FSM, counters and PWM |
| PS–PL integration | ARM Cortex-A9, AXI and GPIO |
| AXI peripheral design | AXI4-Lite and custom IP |
| Serial interfaces | UART, SPI and I²C |
| Embedded Linux | Bootloader, kernel and device tree |
| Functional verification | SystemVerilog testbench and CDC |
| FPGA debugging | Vivado ILA and timing analysis |

## Board references

- [EBAZ4205 hardware resources and photographs](https://github.com/xjtuecho/EBAZ4205)
- [Original schematic PDF](https://github.com/xjtuecho/EBAZ4205/blob/master/HW/ebaz4205/EBAZ4205-SCH.pdf)
- [Community KiCad reconstruction](https://github.com/xjtuecho/EBAZ4205/tree/master/HW/ebaz4205/kicad)
- [Bare-metal Ethernet configuration example](https://github.com/xjtuecho/EBAZ4205/wiki/Bare-Metal-Network-Example)
