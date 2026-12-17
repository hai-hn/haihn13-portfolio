# AMD Kria KV260 Vision AI Starter Kit

## Overview

<a href="https://www.amd.com/en/products/system-on-modules/kria/k26/kv260-vision-starter-kit.html"><img align="left" width="330" hspace="16" src="images/kv260.jpg" alt="AMD Kria KV260 Vision AI Starter Kit"></a>

**Smart Camera development with Yocto Linux and FPGA acceleration**

I used the KV260 to integrate a Yocto-based Linux system with a Deep Learning Processing Unit (DPU) for the [Smart Camera project](../../projects/04-kv260-edge-ai/). Linux runs on the Arm Cortex-A53 cores. The DPU uses programmable logic to accelerate neural network inference.

The kit pairs a K26 system-on-module (SOM) with a vision carrier card. The SOM contains the MPSoC, DDR4 and boot flash. The carrier exposes camera inputs, display outputs, networking and debug ports.

<br clear="all">

## Hardware interfaces

[![KV260 carrier card connector guide](images/kv260-interfaces.jpg)](images/kv260-interfaces.jpg)

[Board image source](https://github.com/vortexgpgpu/vortex_tutorials/blob/main/Exercises/expected/a13/kv260.jpg) · [AMD product photos and connector guide](https://www.amd.com/en/products/system-on-modules/kria/k26/kv260-vision-starter-kit.html) · [Connector assignments in UG1089](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Interfaces)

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

[![KV260 carrier card and K26 SOM showing power, video splitter, Ethernet PHY, USB hub, camera interfaces and Pmod](images/kv260-starter-kit-block-diagram.svg)](images/kv260-starter-kit-block-diagram.svg)

Adapted from [AMD DS986, Figure 1](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Product-Details) · [Original diagram](images/kv260-starter-kit-block-diagram.webp)

### Component datasheets and references

| Component | Function | Technical reference |
|---|---|---|
| AMD XCK26 | Zynq UltraScale+ MPSoC on the K26 SOM | [AMD DS987 – K26 SOM](https://docs.amd.com/r/en-US/ds987-k26-som/Functional-Overview-and-Block-Diagram) |
| Micron MT25QU512A | 512 Mb QSPI NOR flash for boot firmware | [MT25QU512A datasheet](https://datasheet.lcsc.com/datasheet/pdf/ed5ed512a59ab63690c81d352ccdc1be.pdf?productCode=C2061934) |
| Infineon SLM 9670 | SPI trusted platform module, TPM 2.0 | [Infineon product details](https://www.infineon.com/part/SLM-9670) |
| onsemi AP1302 | Image processing on the IAS0 camera path (J7) | [AP1302 product overview](https://www.onsemi.com/parametrics/AP1302/create-overview-pdf) |
| Kinetic Technologies STDP4320 | DisplayPort splitter serving HDMI and DisplayPort outputs | [STDP4320 datasheet brief](https://www.mouser.com/datasheet/2/936/STDP4320_03c-3105399.pdf) |
| Texas Instruments DP83867 | Gigabit Ethernet PHY between the MPSoC and RJ45 | [DP83867IR family reference](https://www.ti.com/lit/ds/symlink/dp83867ir.pdf) |
| Microchip USB5744 | Four-port USB 3.0 hub | [USB5744 datasheet](https://ww1.microchip.com/downloads/en/DeviceDoc/USB5744-Data-Sheet-DS00001855H.pdf) |
| FTDI FT4232H | USB bridge for JTAG and UART (J4) | [FT4232H datasheet](https://ftdichip.com/wp-content/uploads/2024/09/DS_FT4232H.pdf) |
| Skyworks Si5332 | Carrier clock generator (U17) | [Si5332 datasheet](https://www.skyworksinc.com/Application-Pages/-/media/SkyWorks/SL/documents/public/data-sheets/si5332-datasheet.pdf) |

**Revision notes.** The part numbers refer to the [KV260 Rev B carrier overlay](https://github.com/Xilinx/linux-xlnx/blob/master/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso), [K26 Rev A device tree](https://github.com/Xilinx/linux-xlnx/blob/master/arch/arm64/boot/dts/xilinx/zynqmp-sm-k26-revA.dts) and [FTDI bring-up notes](https://github.com/tomverbeure/kv260_bringup). The K26 source identifies U144 as SLM9670 and uses the `infineon,slb9670` driver compatibility string. Check the physical board revision before selecting replacement parts.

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

## Clock architecture

![PS-to-PL clocks, carrier references and camera data path](images/kv260-clocks.svg)

The K26 oscillator drives `PS_REF_CLK`. The PS can supply up to four clocks to the PL. Check the implemented Vivado clock report for the actual AXI and DPU frequencies.

On the Rev B carrier, the Si5332 generates 125, 25, 48, 24, 26 and 27 MHz outputs. The Linux device tree assigns 27, 26 and 125 MHz to PS-GTR references 0, 1 and 2 respectively.

**Video clock crossings.** The bottom row shows a camera data path. The sensor clock lane does not set the AXI4-Stream frequency. If the receiver and downstream video logic use asynchronous clocks, use a clock converter or asynchronous FIFO. Check the crossing with `report_cdc -details` and verify frame boundaries under backpressure in simulation.

[AMD DS987 – PS reference](https://docs.amd.com/r/en-US/ds987-k26-som/Sideband-Signals) · [AMD PG201 – PS ports](https://docs.amd.com/r/en-US/pg201-zynq-ultrascale-plus-processing-system/Port-Descriptions) · [Rev B clock assignments](https://github.com/Xilinx/linux-xlnx/blob/master/arch/arm64/boot/dts/xilinx/zynqmp-sck-kv-g-revB.dtso)

## Boot architecture

![QSPI boot firmware hands off to microSD through U-Boot](images/kv260-boot.svg)

The default QSPI32 boot path reaches U-Boot using firmware on the SOM. The boot image includes the first-stage bootloader (FSBL), platform management firmware (PMUFW), Arm Trusted Firmware (ATF) and U-Boot. The A/B firmware scheme provides a fallback image. The final two blocks show the Yocto Smart Camera use case.

**Debug checkpoint.** Capture the serial log through J4. If U-Boot starts but Linux does not, check microSD detection, the selected boot entry and the kernel and device tree paths. If Linux starts but cannot mount the root file system, compare the kernel’s `root=` argument with the card’s partition identifiers.

[AMD UG1089 – Primary boot device](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Primary-Boot-Device) · [Firmware and OS handoff](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Boot-Devices-and-Firmware-Overview)

## Power supply architecture

![12 V carrier input, 5 V SOM supply and PS and PL peripheral enables](images/kv260-power.svg)

The carrier supplies 5 V at up to 3 A to the SOM. Once that rail is valid, the carrier releases the active-low power-off signal. The SOM sequences its internal rails and signals the carrier to enable PS peripheral supplies, then PL peripheral supplies and the HPIO and HDIO bank voltages.

**Power measurement.** The INA260 at I²C address `0x40` monitors the 5 V SOM supply. To evaluate the Smart Camera workload, compare idle, capture-only and inference power at the same resolution and frame rate. Report these as SOM measurements. Whole-kit power requires a separate reading at J12.

[AMD DS986 – Electrical specifications](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Power-and-Electrical) · [AMD DS987 – Power sequencing](https://docs.amd.com/r/en-US/ds987-k26-som/Power-Sequencing) · [TI INA260 datasheet](https://www.ti.com/lit/ds/symlink/ina260.pdf)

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
