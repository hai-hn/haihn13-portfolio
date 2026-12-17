# EZ-ZYNQ7 · EBAZ4205 + EXP

[PCB Design](../) · [Platform specifications and labs](../../development-boards/ez-zynq7/)

The EXP daughter board uses a **2-layer PCB** and connects the EBAZ4205 to displays, serial devices and external modules for FPGA labs. The assembled EZ-ZYNQ7 platform uses either a Zynq-7010 or a Zynq-7020.

[![EXP daughter board on the left and EBAZ4205 main board on the right](../../development-boards/ez-zynq7/images/ez-zynq7.jpg)](../../development-boards/ez-zynq7/images/ez-zynq7-interfaces.jpg)

## Expansion board interfaces

![Expansion board block diagram](../../development-boards/ez-zynq7/ebaz4205-extension-board.svg)

| EXP interface | Example lab |
|---|---|
| 18-pin header, including power and ground | Connect an external digital sensor |
| HDMI output | Generate a video test pattern |
| UART | Exchange commands and status with a host |
| Two push buttons and two LEDs | Debounce inputs and display a counter |

The two buttons on EXP are separate from the S2 and S3 MIO buttons on the main board.

[Annotated interface map](../../development-boards/ez-zynq7/images/ez-zynq7-interfaces.jpg) · [EBAZ4205 architecture](../../development-boards/ez-zynq7/ebaz4205-board-architecture.svg)
