# BeagleBone Black — TI AM3358 Sitara

## Overview

<img align="left" width="340" src="images/board.jpg" alt="BeagleBone Black, top view">

The BeagleBone Black combines a 1 GHz Arm Cortex-A8 running embedded Linux with two 200 MHz programmable real-time units (PRUs). Linux handles storage, networking and applications. The PRUs can sample inputs or generate outputs with precise timing independently of the Linux scheduler.

[Connector guide](#hardware-interfaces) · [Architecture](#board-level-architecture) · [Schematics](#schematics-and-component-references)

<br clear="all">

## Board-level architecture

![AM3358 interconnect, memory and external interfaces](images/architecture.svg)

The diagram uses the 4 GB eMMC configuration introduced with Rev C. Earlier boards shipped with 2 GB. The external memory interface connects the Cortex-A8 system to 512 MiB of DDR3L over a 16-bit bus.

### Real-time I/O with PRU-ICSS

For a pulse capture application, a PRU can poll a mapped input and record edge timestamps in local memory. It can then transfer a batch to shared RAM and interrupt the Cortex-A8. This keeps Linux scheduling latency out of the sampling loop. The buffer size and the maximum time between reads determine when samples could be lost.

## Hardware interfaces

![Power, serial console, USB, Ethernet, boot switch, microSD and HDMI](images/connectors.jpg)

| Interface | Board connection | Integration detail |
|---|---|---|
| P8 and P9 | Two 46-pin headers | Check pin multiplexing against eMMC and HDMI before assigning GPIO or PRU signals. Digital I/O uses 3.3 V and analog inputs accept up to 1.8 V. |
| UART0 | Six-pin debug header | Use a 3.3 V USB-to-UART adapter for boot messages at 115200 8N1. |
| Ethernet | CPSW → MII → LAN8710A → RJ45 | 10/100 Mb/s |
| USB | USB0 Mini-B and USB1 Type-A | Device connection to a PC and host port for peripherals |
| Micro HDMI | LCD controller and McASP → HDMI transmitter | Parallel video and serial audio share expansion pins. |
| Controls | S2 boot, reset, power and four user LEDs | S2 changes the boot straps at power-up. |

## Embedded Linux boot

![Boot source selection and typical U-Boot sequence](images/boot.svg)

The AM3358 boot ROM normally checks eMMC (MMC1, 8-bit bus) before microSD (MMC0, 4-bit bus). To bypass eMMC, hold S2 while applying power with a bootable microSD inserted. A warm reset does not resample the boot straps.

In a typical U-Boot setup, the ROM loads the secondary program loader (MLO). It initializes DDR and loads U-Boot. U-Boot selects the Linux kernel and device tree. The kernel mounts the root filesystem and starts the first userspace process. The bootloader and root filesystem can reside on different devices.

## Schematics and component references

![Processor, memory, PMIC, Ethernet PHY and HDMI transmitter on a reference board](images/components.jpg)

Choose the schematic matching the board revision. The reference photographs show an earlier layout.

| Schematic | HDMI transmitter | Sheets |
|---|---|---|
| [Rev C3 PDF](hardware/BBB-Rev-C3.pdf) | TDA19988 | 7 DDR, 8 eMMC, 9 Ethernet, 10 HDMI, 11 expansion |
| [Rev D1 PDF](hardware/BBB-Rev-D1.pdf) | IT66122FN | 7 DDR, 8 eMMC, 9 Ethernet, 10 HDMI, 11 expansion |

| Component | Function | Manufacturer documentation |
|---|---|---|
| AM3358BZCZ100 | Sitara processor and PRU-ICSS | [TI datasheet](https://www.ti.com/lit/ds/symlink/am3358.pdf) · [Technical reference manual](https://www.ti.com/lit/ug/spruh73q/spruh73q.pdf) |
| TPS65217C | Supply sequencing and voltage regulation | [TI TPS65217](https://www.ti.com/product/TPS65217) |
| TPS2051B | USB host power switch | [TI TPS2051B](https://www.ti.com/product/TPS2051B) |
| LAN8710A | Ethernet physical layer | [Microchip LAN8710A](https://www.microchip.com/en-us/product/LAN8710A) |

Board photographs and schematics courtesy of BeagleBoard.org. See the [System Reference Manual](https://docs.beagleboard.org/boards/beaglebone/black/index.html), [Rev C3 design files and images](https://github.com/beagleboard/beaglebone-black/tree/d1703713e525d1c02d74cccfd6f5a040ea8f48f9) and [Rev D1 schematic source](https://github.com/beagleboard/beaglebone-black/blob/master/BBB-SCH.pdf).

[16-port IP PBX carrier board](../../pcb-design/beaglebone-ip-pbx/) · [TI AM335x architecture notes](../../technical-notes/01-processor-and-soc-architecture/texas-instruments/am335x/) · [Development boards](../)
