# Analog Devices ADSP-BF548 EZ-KIT Lite

## Overview

<p align="center"><img src="images/bf548-kit.gif" width="540" alt="Blackfin BF548 EZ-KIT Lite with LCD and keypad"></p>

The BF548 combines a Blackfin DSP with a 4.3-inch touchscreen, multichannel audio, Ethernet and two CAN interfaces. The LCD illustrates how the processor divides work between peripherals. EPPI0 sends pixels to the panel while SPI0 reads touch coordinates from a separate controller.

[Top view](images/bf548-top.gif) · [Bottom view and hard drive](images/bf548-bottom.gif) · [Three architecture diagrams (PDF)](hardware/bf548-diagrams.pdf) · [Original schematics (ADI, Appendix B)](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=113)

Board photographs courtesy of [Analog Devices](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/bf548-ezlite.html). The component references follow the [evaluation system manual, Rev. 1.4, July 2012](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf).

## Hardware interfaces

[![Top view with LCD, keypad, boot switch, serial interfaces and processor identified](images/bf548-interfaces.jpg)](images/bf548-interfaces.jpg)

| Connector or control | Function | Board connection |
|---|---|---|
| J4 | 10/100 Ethernet | LAN9218 MAC and PHY on asynchronous bank 1 |
| J5 | SD card | Four-bit SD interface |
| J6 | DB9 RS-232 | UART1 through ADM3202 |
| J7 | DC input | 7.5 V, 4 A supply specified in the manual |
| J8 / J9 / J10 | Audio | Microphone and line input / surround outputs / front or headphone output |
| J11 / J12 | Dual CAN | Two TJA1041 transceivers |
| J14 | Hard drive | ATA/ATAPI controller using external address and data pins |
| P1 / P3 | User input and host access | 4 × 4 keypad / host interface |
| P4 | USB 2.0 high-speed OTG | Mini-AB host or device port |
| P6 / P7 / P8 | Expansion | SPORT2 / SPORT3 / PPI1 |
| LED1–LED6 | Active-high user LEDs | PG6–PG11, shared with SPI1 functions |
| ZP4 | External emulator | An attached JTAG emulator disables the USB debug agent |

[Connector locations in Figure 2-5](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=89) · [Switch locations in Figure 2-2](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=71)

## Board-level architecture

[![Blackfin BF548 memory, display, audio, storage and communications](images/bf548-architecture.svg)](images/bf548-architecture.svg)

### Memory and bus sharing

| Device | Capacity | Processor interface |
|---|---:|---|
| U1 · Micron MT46V32M16 | 64 MiB | 32M × 16 DDR SDRAM on DDRCS0 |
| U5 · Intel PC28F128P33 | 16 MiB | 16-bit burst flash on AMS0, default boot source |
| U3 · ST NAND02 | 2 Gbit (256 MiB) | NAND controller and eight external data lines |
| U6 · ST M25P16 | 16 Mbit (2 MiB) | SPI0, chip select 1 |
| J14 · 2.5-inch hard drive | Kit-dependent | Parallel ATA |

The DDR controller has a dedicated memory connection. Burst flash, NAND, Ethernet and the ATA interface share external data pins. Transfers to these devices contend for bus time. The LAN9218 register window occupies `0x24000000–0x2400007F`. SW16 position 3 routes its interrupt to PE8.

The ADI product page lists a 40 GB drive and the Rev. 1.4 manual describes an 80 GB drive. The connector and bus type are the same across these descriptions.

## Display, touch and audio

![Display DMA, touch acquisition, audio capture and playback](images/bf548-media.svg)

**Display.** The Sharp LQ043T1DG01 has 480 × 272 pixels. In 24-bit mode, EPPI0 uses six pins shared with EPPI1 D0–D5. Switching to 18-bit RGB frees those pins. Check SW17 before using another parallel peripheral.

**Frame-buffer sizing.** A tightly packed RGB888 frame occupies 480 × 272 × 3 = 391,680 bytes. Double buffering needs 765 KiB before stride padding. A 32-bit pixel container increases that allocation to 1,020 KiB.

**Touch.** The AD7877 and serial flash share SPI0. Select the touchscreen with SPI0SEL2 and flash with SPI0SEL1. When video works but touch does not, check the SPI selection and interrupt routing separately from the display timing.

**Audio.** SPORT0 connects directly to the AD1980 AC’97 codec. The diagram shows a DMA-based processing example. Capture and playback use separate memory buffers.

## Power, clock and boot architecture

![Power measurement points, clock generation and default boot path](images/bf548-startup.svg)

| Reference | Purpose |
|---|---|
| 25 MHz CLKIN | Processor PLL reference. The configured PLL and dividers determine CCLK and SCLK. |
| 32.768 kHz crystal | Real-time clock |
| U13 · 24 MHz | USB OTG reference |
| JP4 / JP5 / JP6 | Processor core, external I/O and DDR supply measurement points |

### SW1 boot selection

| Rotary position | Boot source |
|---|---|
| 0 | Idle |
| 1 | 16-bit burst flash (default) |
| 2 | 16-bit asynchronous FIFO |
| 3 / 4 | SPI memory / SPI host |
| 5 / 6 | TWI memory / TWI host |
| 7 | UART host |
| A | DDR SDRAM |
| E / F | 16-bit / 8-bit host DMA |

Positions 8, 9, B, C and D are reserved. See [Table 2-11](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=71) for the switch encoding.

## Component datasheets and schematics

| Component | Function | Reference |
|---|---|---|
| U2 · ADSP-BF548 | Blackfin processor | [BF54x datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adsp-bf542_bf544_bf547_bf548_bf549.pdf) |
| Sharp LQ043T1DG01 | LCD timing and mapping | [Display interface](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=43) |
| U9 · AD7877 | Touchscreen controller | [ADI product and datasheet](https://www.analog.com/en/products/ad7877.html) |
| U11 · AD1980 | 5.1-channel AC’97 codec | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/AD1980.pdf) |
| U14 · LAN9218 | Ethernet MAC and PHY | [Microchip product and datasheet](https://www.microchip.com/en-us/product/lan9218) |
| U21 / U33 · TJA1041 | High-speed CAN transceivers | [Datasheet](https://www.nxp.com/docs/en/data-sheet/TJA1041.pdf) |
| U32 · ADM3202 | RS-232 transceiver | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adm3202_3222_1385.pdf) |
| VR3 · ADP1864 | Step-down controller | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/ADP1864.pdf) |

[Original system architecture, Figure 2-1](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=58) · [Bill of materials, Appendix A](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=99) · [Circuit schematics, Appendix B](https://www.analog.com/media/en/technical-documentation/user-guides/ADSP-BF548_ezkit_man_rev.1.4.pdf#page=113)

## Development tools

Analog Devices documents VisualDSP++ and CrossCore Embedded Studio for this kit. The onboard debug agent supports program loading, breakpoints and memory inspection. The USB OTG application port is separate from the debugger.

[Related board — ADSP-BF533 EZ-KIT Lite](../adsp-bf533-ezkit/)
