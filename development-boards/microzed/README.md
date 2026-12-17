# Avnet MicroZed 7010 — Zynq-7000 System-on-Module

## Overview

**1 GB DDR3 on a 32-bit PS memory interface.** The MicroZed 7010 provides four times the memory capacity of the [EZ-ZYNQ7 7010](../ez-zynq7/) with the same XC7Z010 device. The extra memory gives Linux, DMA buffers and video frames more room without changing the programmable logic resources.

## Board-level architecture

[![MicroZed 7010 core board showing PS and PL, DDR3, flash, Ethernet, USB, debug and expansion signals](images/microzed-architecture.svg)](images/microzed-architecture.svg)

The processing system (PS) owns the memory controller and onboard peripherals. The programmable logic (PL) exchanges data with the PS through AXI. A custom accelerator can access DDR through a PS high-performance port without using external PL pins.

**Standalone operation.** The module powers the PL fabric internally. External PL I/O requires separate VCCO supplies for banks 34 and 35. The onboard Pmod, push button and user LED connect to PS MIO and remain accessible without those supplies.

[Avnet hardware guide — original block diagram](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=7) · [MicroHeader connections](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=18)

## Memory architecture

| Resource | MicroZed 7010 | Connection |
|---|---|---|
| DDR3 | 2 × 256M × 16 bits = 1 GiB | Dedicated 32-bit PS DDR interface |
| QSPI NOR | 128 Mbit = 16 MiB | Quad data lines with clock feedback |
| microSD | Removable boot and file storage | PS SD0 through a voltage translator |

The two DDR devices share address and control signals. Each supplies half of the 32-bit data bus. Avnet specifies a maximum interface rate of 1,066 MT/s. At that rate, the theoretical peak is **4.26 GB/s** before refresh, arbitration and protocol overhead.

| Zynq-7010 board | DDR3 capacity | Data width |
|---|---:|---:|
| [EZ-ZYNQ7](../ez-zynq7/) | 256 MiB | 16 bits |
| MicroZed | 1 GiB | 32 bits |

When porting a design, apply the MicroZed PS DDR configuration and regenerate the initialization code. Check the address range used by the linker, Linux and DMA buffers.

## Hardware interfaces

| Interface | Zynq connection | Board implementation |
|---|---|---|
| Gigabit Ethernet | RGMII on MIO 16–27, MDC/MDIO on 52–53 | Marvell 88E1512 PHY and J1 RJ45 |
| USB 2.0 host | USB0, ULPI on MIO 28–39 | USB3320 PHY and J1 Type-A port |
| Serial console | UART1, TX on MIO 48 and RX on 49 | CP2104 USB bridge |
| QSPI | MIO 1–6 and feedback on 8 | S25FL128S NOR flash |
| microSD | MIO 40–45, card detect on 46 | Four-bit SD0 data bus |
| Pmod J5 | MIO 0 and 9–15 | Eight 3.3 V signals shared with the MicroHeaders |
| User input / output | MIO 51 / MIO 47 | PB1 push button / D3 active-high LED |
| JTAG J3 | Dedicated debug interface | External cable, 14-pin header |
| JX1 and JX2 | PL banks 34 and 35 | Two 100-pin connectors expose 100 PL I/O signals in total, plus shared signals, power and control |

## Clock architecture

| Source | Destination | Function |
|---|---|---|
| 33.333 MHz oscillator | PS_CLK | Reference for the Zynq PS clock subsystem |
| PS clock subsystem | FCLK_CLK0 through FCLK_CLK3 | Up to four independently configured fabric clock outputs |
| 25 MHz oscillator | Marvell 88E1512 | Ethernet PHY reference |

The 33.333 MHz oscillator feeds the PS. Use the Vivado clock report to identify the actual AXI and custom RTL clock frequencies.

## Power and reset

![MicroZed standalone supply sequence and release of PS power-on reset](images/microzed-power.svg)

The USB-to-UART connector can supply 5 V for standalone operation. Avnet notes that a 500 mA USB source may be insufficient with active PL logic or USB host loads. The arrows show the **enable order** of the regulators.

| Rail | Reference component | Load |
|---|---|---|
| 1.0 V | TLV62130 | Core logic |
| 1.8 V | TLV62130 | Auxiliary circuits and PS bank 501 |
| 1.5 V | TLV62130 | DDR3 |
| 3.3 V | TLV62150 | PS bank 500 and Pmod |
| 0.75 V | TPS51206 | DDR termination |

## Boot configuration

The boot straps are sampled at power-on reset. SW2 asserts system reset (`PS_SRST_B`) without resampling them. Power-cycle the module after changing the boot jumpers.

| Boot source | JP3 · MIO 5 | JP2 · MIO 4 |
|---|---|---|
| JTAG | 1–2 | 1–2 |
| QSPI | 2–3 | 1–2 |
| microSD | 2–3 | 2–3 |

JP1 (MIO 2) selects the JTAG chain configuration. Pins 1–2 select cascaded PS/PL JTAG and pins 2–3 select independent chains.

## Component datasheets and references

Part numbers follow the [Avnet MicroZed Hardware User Guide, 22 January 2015](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf). Component substitutions depend on board revision. For example, Avnet lists the TXS02612 microSD translator on revision F and the MAX13035E on earlier revisions.

| Component | Function | Reference |
|---|---|---|
| AMD XC7Z010-CLG400 | Zynq-7000 SoC | [DS190](https://docs.amd.com/v/u/en-US/ds190-Zynq-7000-Overview) · [UG585](https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM) |
| Micron MT41K256M16HA-125:E | Two DDR3L devices operated at 1.5 V | [Avnet DDR interface](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=8) |
| Spansion S25FL128S | Boot flash | [Avnet QSPI wiring](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=10) |
| Marvell 88E1512 | Gigabit PHY | [Avnet RGMII connections](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=16) |
| Microchip USB3320 | USB 2.0 PHY | [Datasheet](https://ww1.microchip.com/downloads/aemDocuments/documents/UNG/ProductDocuments/DataSheets/USB3320-Data-Sheet-DS00001792.pdf) |
| Silicon Labs CP2104 | USB-to-UART bridge | [Datasheet](https://www.silabs.com/documents/public/data-sheets/cp2104.pdf) |
| TI TLV62130 / TLV62150 | Buck regulators | [TLV62130](https://www.ti.com/product/TLV62130) · [TLV62150](https://www.ti.com/product/TLV62150) |
| TI TPS51206 | DDR termination | [Datasheet](https://www.ti.com/lit/ds/symlink/tps51206.pdf) |
