# AMD Kria KV260 Vision AI Starter Kit

## Overview

<a href="https://www.amd.com/en/products/system-on-modules/kria/k26/kv260-vision-starter-kit.html"><img align="left" width="330" hspace="16" src="https://www.amd.com/content/dam/amd/en/images/products/som/2362834-kv260-product.jpg" alt="AMD Kria KV260 Vision AI Starter Kit"></a>

**Smart Camera development with Yocto Linux and FPGA acceleration**

I used the KV260 to integrate a Yocto-based Linux system with a Deep Learning Processing Unit (DPU) for the [Smart Camera project](../../projects/04-kv260-edge-ai/). Linux runs on the Arm Cortex-A53 cores. The DPU uses programmable logic to accelerate neural network inference.

The kit pairs a K26 system-on-module (SOM) with a vision carrier card. The SOM contains the MPSoC, DDR4 and boot flash. The carrier exposes camera inputs, display outputs, networking and debug ports.

<br clear="all">

## Hardware interfaces

[![AMD KV260 carrier card connector guide](https://www.amd.com/content/dam/amd/en/images/products/som/2350618-kv260-product-specs.jpg)](https://www.amd.com/content/dam/amd/en/documents/products/som/kria/k26/kv260-product-brief.pdf#page=2)

[AMD product photos and connector guide](https://www.amd.com/en/products/system-on-modules/kria/k26/kv260-vision-starter-kit.html) · [Connector assignments in UG1089](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Interfaces)

| Connector | Interface | Signal path |
|---|---|---|
| J7 | IAS0, four MIPI lanes | Camera through the onsemi AP1302 image signal processor (ISP) |
| J8 | IAS1, four MIPI lanes | Camera directly to the MPSoC |
| J9 | Raspberry Pi camera, 15 pins | Two MIPI lanes directly to the MPSoC |
| J5 / J6 | HDMI 1.4 / DisplayPort 1.2a | Video output |
| J10 / U44 / U46 | Gigabit Ethernet / four USB 3.0 ports | Network and USB peripherals |
| J2 | 12-pin Pmod | External digital I/O |
| J4 / J3 | Micro-USB / direct JTAG | FTDI UART and JTAG on J4, direct JTAG on J3 |
| J11 | microSD | OS image and root file system |
| J12 / J13 | 12 V input / fan supply | Carrier power and SOM cooling |
| SW1 / SW2 | Firmware update / reset | Boot firmware maintenance and SOM reset |

## Board-level architecture

### KV260 starter kit block diagram

[![KV260 carrier card and K26 SOM showing power, video splitter, Ethernet PHY, USB hub, camera interfaces and Pmod](images/kv260-starter-kit-block-diagram.webp)](images/kv260-starter-kit-block-diagram.webp)

*Source — AMD, [Kria KV260 Vision AI Starter Kit Data Sheet (DS986), Figure 1](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Product-Details).*

### K26 SOM and Smart Camera interfaces

![K26 SOM, carrier interfaces and Smart Camera accelerator](kv260-architecture.svg)

The diagram shows the carrier connections at the SOM boundary. The DPU and video blocks represent a Smart Camera configuration loaded into the PL. Camera routing depends on the selected connector. For example, a capture failure on J7 calls for checking the AP1302 configuration. J8 and J9 bypass that device.

### K26 SOM specifications

| Resource | Starter kit configuration |
|---|---|
| Processing system (PS) | Quad-core Arm Cortex-A53 and dual-core Arm Cortex-R5F |
| Programmable logic (PL) | 256K system logic cells, approximately 1.2K DSP slices |
| On-chip memory | 144 block RAM blocks and 64 UltraRAM blocks |
| External memory | 4 GB non-ECC DDR4 |
| Boot storage | 512 Mb (64 MiB) QSPI flash for firmware, microSD for Linux |
| eMMC | Unpopulated on the starter kit SOM |

## Smart Camera integration

A useful way to debug the system is to isolate capture, inference and display. The following checks apply to a reference pipeline. They describe how to verify each stage.

| Stage | Check | Evidence to collect |
|---|---|---|
| Linux boot | Confirm the kernel, device tree and root file system match the board image. | J4 serial log and kernel messages |
| Video capture | Inspect the media graph and capture frames before enabling inference. | Sensor format, resolution, timestamps and dropped frames |
| DPU inference | Check that the compiled model targets the loaded DPU. Run a known input frame. | Model and accelerator identifiers, output compared with a reference |
| Display | Overlay the result and compare the displayed frame with the captured input. | Output frame, end-to-end latency and sustained frame rate |

### Development tools

| Task | Tool |
|---|---|
| Hardware design and debug | Vivado, AXI interfaces and Integrated Logic Analyzer |
| Embedded Linux image build | Yocto Project and BitBake |
| Video inspection | V4L2, media-ctl and GStreamer |
| Model deployment | Vitis AI and VART for compatible DPU designs |

## Technical references

- [AMD DS986 — KV260 starter kit specifications](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Product-Details)
- [AMD DS987 — K26 processing system](https://docs.amd.com/r/en-US/ds987-k26-som/Processing-System)
- [AMD UG1089 — Boot devices and firmware](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Boot-Devices-and-Firmware-Overview)
- [AMD / Xilinx Smart Camera reference application](https://github.com/Xilinx/smartcam)
