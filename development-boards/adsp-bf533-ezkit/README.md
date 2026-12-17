# Analog Devices ADSP-BF533 EZ-KIT Lite

## Overview

The BF533 EZ-KIT Lite combines a Blackfin fixed-point processor, external SDRAM, a multichannel audio codec and analog video interfaces. Two separate paths connect the audio codec to the processor. SPORT0 carries the samples while SPI configures the codec. For video, the decoder and encoder share one parallel port.

[Analog Devices board photo and product page](https://www.analog.com/en/resources/evaluation-hardware-and-software/evaluation-boards-kits/bf533-ezlite.html) · [Connector layout, Figure 2-4](https://www.analog.com/media/en/dsp-documentation/evaluation-kit-manuals/288418312ADSP_BF533_EZ_KIT_Lite_Manual_Rev._3.1.pdf#page=57) · [Board schematics](https://www.analog.com/media/en/dsp-documentation/evaluation-kit-manuals/288418312ADSP_BF533_EZ_KIT_Lite_Manual_Rev._3.1.pdf#page=72)

## Board-level architecture

[![Blackfin BF533 processor, memory buses, audio codec, video interfaces and debug ports](images/bf533-architecture.svg)](images/bf533-architecture.svg)

The external bus interface unit (EBIU) separates synchronous SDRAM from asynchronous flash and SRAM. The processor can use DMA to transfer blocks of samples or pixels between peripherals and memory while the core processes a previous block.

### Hardware interfaces

| Connector or control | Function | Processor connection |
|---|---|---|
| J5 / J4 | Four analog inputs and six analog outputs | AD1836A via SPORT0, SPI chip select on PF4 |
| J8 | Analog video input and output | ADV7183B decoder and ADV7171 encoder on the shared PPI |
| P2 | DB9 RS-232 | UART through the ADM3202 level translator |
| P3 / P6 | External serial interfaces | SPORT1 / SPI |
| SW4–SW7 | Four active-high user buttons | PF8–PF11 through SW9 |
| LED4–LED9 | Six active-high user LEDs | Memory-mapped Port B bits 0–5 on U5 |
| J1–J3 | Expansion connector footprints | Memory bus, peripherals, programmable flags and control signals |
| ZP4 | External JTAG emulator | Connecting an emulator disables the onboard USB debug interface |
| J9 | Board power | 7.5 V DC, 2 A supply, center positive |

### Memory architecture

| Memory | Capacity | Interface and use |
|---|---:|---|
| BF533 L1 | 148 KiB total | 80 KiB instruction, 64 KiB data and 4 KiB scratchpad |
| U8 SDRAM | 64 MiB | 32M × 16 bits on SMS0 for program data and frame buffers |
| U5 and U6 primary flash | 2 MiB total | Nonvolatile program and boot storage |
| U5 and U6 secondary flash | 128 KiB total | Additional nonvolatile storage |
| U5 and U6 SRAM | 64 KiB total | Asynchronous storage on the same devices |

The two PSD4256G6V devices also provide memory-mapped I/O. For example, writing a user LED changes a Port B register on U5. Reading a push button uses the processor’s programmable flag registers.

## Audio and video signal paths

![Audio capture and playback over SPORT0, followed by the two alternative PPI video modes](images/bf533-media.svg)

**Audio.** In TDM mode, the board supports all input and output channels at up to 48 kHz. A double-buffered implementation can process one block while DMA fills the other. For example, 48 frames per block at 48 kHz give the DSP 1 ms before the next block arrives.

**Video.** The last two rows show alternative PPI configurations. For capture, the ADV7183B drives the 8-bit bus. For playback, the BF533 drives the ADV7171. Check the SW3 routing, decoder output enable and PPI direction together before changing modes. PF0 and PF1 provide the serial control clock and data for both video devices.

## Clock, power and boot architecture

![Power supply, clock generation and SW11 boot selection](images/bf533-startup.svg)

| Clock | Function |
|---|---|
| 27 MHz processor reference | The PLL and dividers set the core clock (CCLK) and system clock (SCLK). SDRAM timing depends on SCLK. |
| 12.288 MHz oscillator U11 | Audio codec master clock |
| PPI clock | Flash A Port A bits 5–4 select the local 27 MHz oscillator, decoder pixel clock or expansion clock |
| 32.768 kHz crystal | Real-time clock |

### Boot mode selection

| SW11 position 1 · BMODE0 | SW11 position 2 · BMODE1 | Startup mode |
|---|---|---|
| ON | ON | Execute from 16-bit external memory |
| OFF | ON | Flash boot (factory default in the reference manual) |
| ON | OFF | SPI slave boot from an external host |
| OFF | OFF | SPI EEPROM boot |

### Development and debug

The original Analog Devices environment uses VisualDSP++ with the onboard USB debugger or an external JTAG emulator. For standalone boot, check SDRAM initialization independently of the debugger. VisualDSP++ can initialize the SDRAM registers automatically and mask missing startup code.

## Components and datasheets

The part numbers below follow the [Analog Devices evaluation system manual, Rev. 3.1, Appendix A](https://www.analog.com/media/en/dsp-documentation/evaluation-kit-manuals/288418312ADSP_BF533_EZ_KIT_Lite_Manual_Rev._3.1.pdf#page=62). Component population may vary by PCB revision.

| Device | Board function | Reference |
|---|---|---|
| U1 · ADSP-BF533 | Blackfin processor | [Processor datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/ADSP-BF531_BF532_BF533.pdf) |
| U8 · MT48LC32M16A2 | 16-bit SDRAM | [SDRAM timing and registers](https://www.analog.com/media/en/dsp-documentation/evaluation-kit-manuals/288418312ADSP_BF533_EZ_KIT_Lite_Manual_Rev._3.1.pdf#page=31) |
| U5 / U6 · PSD4256G6V | Flash, SRAM and GPIO | [Memory map and I/O](https://www.analog.com/media/en/dsp-documentation/evaluation-kit-manuals/288418312ADSP_BF533_EZ_KIT_Lite_Manual_Rev._3.1.pdf#page=32) |
| U14 · AD1836A | Multichannel audio codec | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/AD1836A.pdf) |
| U28 · ADV7183B | Analog video decoder | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/ADV7183B.pdf) |
| U27 · ADV7171 | Video encoder | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adv7170_7171.pdf) |
| U30 · ADM3202 | RS-232 transceiver | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adm3202_3222_1385.pdf) |
| VR4 · ADP1864 | Step-down power controller | [Datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/ADP1864.pdf) |

## Related project

[Blackfin Embedded IP PBX](../../projects/08-blackfin-ip-pbx/) documents a separate telephony design using SPORT, TDM and DMA. The Si32260 line interfaces belong to that project.
