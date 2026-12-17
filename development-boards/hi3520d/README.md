# HiSilicon Hi3520D — DVR Demo Board

**Reference platform · Hi3520DDMEB Rev. B**

## Overview

The board takes analog camera signals through a CX26828 decoder and sends digital video to the Hi3520D. A live monitor can show the captured frames while the H.264 encoder compresses video for recording. These two paths share the capture stage but use different output hardware.

[Board architecture](#board-level-architecture) · [Video paths](#video-capture-and-recording) · [Schematic guide](#schematic-guide)

## Board-level architecture

![Hi3520D processor, external memory, camera decoder, display, storage and network interfaces](images/architecture.svg)

The Arm Cortex-A9 runs system software and configures the video hardware. External DDR3 holds working data and frame buffers. SPI NOR stores boot code, while the SATA interfaces connect to recording drives.

## Hardware interfaces

| Function | Board implementation | Signal path |
|---|---|---|
| Camera capture | CX26828 analog decoder | Two BT.656 buses feed VIU0 and VIU1 |
| Display | HDMI, VGA and two composite outputs | Digital and analog monitor connections |
| Recording | Two SATA ports | Compressed video to disk |
| Network | Integrated Ethernet PHY | Magnetics and RJ45 |
| Peripheral expansion | Two USB 2.0 ports | Local peripherals or removable storage |
| Control and debug | RS-232, RS-485, JTAG and infrared | Console, external control and hardware debugging |

## Video capture and recording

![Camera input through the decoder to live preview and H.264 recording](images/video-path.svg)

The two input buses can carry multiple camera channels. The reference configurations include eight D1 channels or four 960H channels. These are alternative capture modes.

A working live preview confirms that frames reach the display path. To isolate a recording fault, check for encoded data before testing disk writes. If the encoder produces a valid stream, inspect the storage path and file handling next.

## Memory, clock and boot

| Resource | Reference configuration | Role |
|---|---|---|
| DDR3 SDRAM | 2 Gbit (256 MiB), 16-bit bus | Frame buffers and software workspace |
| SPI NOR | 16 MB | Bootloader and firmware storage |
| Reference clock | 24 MHz crystal | SoC clock source |
| Power | 12 V DC input | Onboard regulators supply the processor, memory and decoder |

During bring-up, the RS-232 console provides visibility into U-Boot startup. Once Ethernet is configured, U-Boot can load a test image over TFTP before writing it to flash.

## Schematic guide

Sheet numbers refer to the 16-sheet Hi3520DDMEB Rev. B design.

| Sheets | Circuit |
|---|---|
| 1–2 | Sheet index and system block diagram |
| 3–6 | Power tree, regulators and SoC supply pins |
| 7–8 | DDR3, system configuration, reset and debug |
| 9–10 | Serial interfaces, Ethernet, storage and USB |
| 11–12 | Analog display and HDMI |
| 13–14 | Video input routing and CX26828 decoder |
| 15–16 | Backboard connections |

## References

- HiSilicon, *Hi3520D/Hi3515A Demo Board User Guide*, issue 00B01, April 2013.
- HiSilicon, *Hi3520D/Hi3515A Hardware Design User Guide*, issue 00B03, April 2013.
- [Hi3520D H.264 Codec Processor for DVR — brief datasheet](https://device.report/m/605a0a4c84d457df72bba39c12fe6ed1e7edea12625ba0cde83524ca71585b85.pdf)

[Hi3520D architecture notes](../../technical-notes/01-processor-and-soc-architecture/hisilicon/hi3520d/) · [Development boards](../)
