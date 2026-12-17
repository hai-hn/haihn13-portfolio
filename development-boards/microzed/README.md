# Avnet MicroZed 7010 — 1 GB DDR3

The MicroZed 7010 is the **1 GB RAM option** for Zynq-7010 development in this portfolio. It provides four times the DDR3 capacity of the [EZ-ZYNQ7 7010 reference board](../ez-zynq7/) while retaining the same XC7Z010 device.

## Core board specifications

| Component | MicroZed 7010 |
|---|---|
| SoC | AMD Xilinx Zynq-7000 XC7Z010, dual Arm Cortex-A9 |
| DDR3 | **1 GB**, 32-bit memory bus |
| Boot storage | 128 Mb (16 MiB) QSPI flash and microSD slot |
| PS reference clock | 33.333 MHz |
| Connectivity | 10/100/1000 Ethernet and USB-to-UART |

## Choosing a Zynq-7010 board

| Board | DDR3 capacity | Bus width |
|---|---:|---:|
| [EZ-ZYNQ7 7010](../ez-zynq7/) | 256 MiB | 16 bits |
| MicroZed 7010 | 1 GiB | 32 bits |

The extra memory leaves more room for Linux services, DMA buffers and video frames. When moving a design between boards, use the target board’s PS DDR configuration and regenerate the initialization code.

[Avnet MicroZed Hardware User Guide, p. 5](https://www.avnet.com/fsp/opasdata/d120001/medias/docus/4/Avnet-MicroZed-7Z010-7Z020-EN-User-Guide.pdf#page=5)
