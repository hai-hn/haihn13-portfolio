# Xilinx XUPV2P — Virtex-II Pro Development System

## Overview

<a href="https://digilent.com/reference/programmable-logic/virtex-ii-pro/start"><img align="left" src="https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p-0.png" alt="Digilent XUPV2P Virtex-II Pro board" width="300" hspace="16"></a>

**Xilinx University Program (XUP) Virtex-II Pro**

A legacy FPGA development board in my hardware portfolio, combining embedded hard PowerPC processors, configurable logic, external memory and high-speed serial interfaces.

Photo: Digilent.

<br clear="all">

## Hardware specifications

| Component | Specification |
|---|---|
| FPGA | XC2VP20 or XC2VP30, FF896; board pictured by Digilent is XC2VP30 |
| Embedded processors | Two PowerPC 405 hard cores |
| XC2VP30 resources | 13,969 slices, 30,816 logic cells, 2,448 Kbit BRAM, 136 multipliers, 8 DCMs |
| High-speed serial | 8 RocketIO MGTs in device; board exposes three SATA ports and SMA MGT link |
| Memory | DDR SDRAM DIMM socket; up to 2 GB supported, installed capacity varies |
| Configuration | XCF32P Platform Flash, System ACE / Type II CompactFlash, USB programming |
| Networking | Intel LXT972A 10/100 Ethernet PHY |
| Audio / video | LM4550 AC'97, TPA6111A2 stereo amplifier, FMS3818 video DAC |
| Serial / expansion | RS-232, two PS/2 interfaces, high/low-speed expansion and GPIO |
| Clock | 100 MHz system, 75 MHz SATA, user clock inputs |
| Power | 5 V regulated input; 1.5 V, 2.5 V, 3.3 V digital rails and low-noise MGT supplies |

## Board-level architecture

![XUPV2P system block diagram](xupv2p-board-architecture.svg)

*Original conceptual functional diagram based on [UG069](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_user_guide.pdf), Chapters 1–2. The FPGA includes fixed PowerPC cores; memory controllers, bus interconnects and application IP are configured in the FPGA design.*

## Power supply architecture

| Device / circuit | Output / function | Supply domain |
|---|---|---|
| TI TPS5461x synchronous buck family | 1.5 V | FPGA core (FPGA_VINT) |
| TI TPS5461x synchronous buck family | 2.5 V | General power, I/O and VCCAUX |
| TI TPS5461x synchronous buck family | 3.3 V | General power and I/O |
| LT1963AEQ-25 (U20, U21) | Two separate 2.5 V LDO outputs | VCC_MGT and VTT_MGT |
| Precision triple supply monitor | Rail supervision / RESET_Z | Reset if digital supplies are outside tolerance |
| Current measurement links | JP5, JP1, JP3 | Measurement of digital supply currents |

The regulator family is referenced in UG069 Appendix F; actual buck ordering codes and monitor part number are not asserted without board schematic/BOM verification. The MGT LDO model is documented in UG069 Figure 2-2. Bring-up considerations include power-good/reset status, supply integrity, clock and JTAG; MGT rails require low-noise supply design.

## Component datasheets and references

| Part / interface | Function | Datasheet / reference |
|---|---|---|
| XC2VP20 / XC2VP30 | Virtex-II Pro FPGA | [AMD DS083](https://docs.amd.com/v/u/en-US/ds083) |
| PowerPC 405 | Embedded hard-core CPU | [AMD UG018](https://docs.amd.com/v/u/en-US/ug018) |
| RocketIO | Multi-gigabit transceivers | [AMD UG024](https://docs.amd.com/v/u/en-US/ug024) |
| XCF32P | Platform Flash | [AMD DS123](https://docs.amd.com/v/u/en-US/ds123) |
| System ACE | CompactFlash configuration controller | [AMD DS080](https://docs.amd.com/v/u/en-US/ds080) |
| DDR SDRAM DIMM | External memory | [UG069, Chapter 2: DDR SDRAM and Appendix F](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_user_guide.pdf) |
| Intel LXT972A | Ethernet PHY | [Intel datasheet (Octopart archive)](https://datasheet.octopart.com/WJLXT972ALC.A4-Intel-datasheet-17853742.pdf) |
| National Semiconductor LM4550 | AC'97 codec | [Original datasheet (MIT archive)](https://web.mit.edu/6.111/www/s2004/NEWKIT/datasheets/LM4550.pdf) |
| TI TPA6111A2 | Audio amplifier | [TI datasheet](https://www.ti.com/lit/ds/symlink/tpa6111a2.pdf) |
| Fairchild FMS3818 | Triple video DAC | [FMS3818 datasheet](https://www.maxlinear.com/ds/fms3818.pdf) |
| TI TPS5461x family | Digital power supplies | [TI TPS54616 product and family datasheet](https://www.ti.com/product/TPS54616) |
| LT1963A | Low-noise MGT LDOs | [Analog Devices LT1963A datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/1963aff.pdf) |
| Supply monitor | Rail supervision | [UG069, Chapter 2 and Appendix F](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_user_guide.pdf) |
| Clock, USB–JTAG, serial and GPIO | Board interfaces | [UG069, Chapters 1–2](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_user_guide.pdf) |

## Video capture expansion — Digilent VDEC1

I used the VDEC1 daughter board with the XUPV2P platform for FPGA-based video capture projects.

![VDEC1 and XUPV2P video capture interface](vdec1-video-capture.svg)

| Component / interface | Specification |
|---|---|
| Video decoder | Analog Devices ADV7183B |
| Analog inputs | Composite (CVBS), S-Video, component (YPbPr) |
| Video standards | NTSC, PAL, SECAM |
| Analog front end | Three 10-bit ADCs at 54 MHz |
| Digital video | 8-bit or 16-bit parallel YCbCr 4:2:2 |
| Timing signals | HS, VS, FIELD, LLC1 / LLC2 |
| Control | I²C-compatible register interface |
| Expansion | 100-pin Hirose FX2 |
| Clock and power | On-board 27 MHz reference, filtered supplies and 75-ohm input termination |

**Integration considerations:** configure decoder registers, map the FX2 pinout and I/O directions, capture video using the decoder-provided clock, and handle synchronization and any clock-domain crossings to downstream logic. The diagram shows the available hardware interfaces, not a reconstructed project RTL design.

**References**

- [Digilent VDEC1 reference manual (including board photograph and connector pinout)](https://digilent.com/reference/_media/vdec1/vdec1_rm.pdf)
- [Analog Devices ADV7183B datasheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adv7183b.pdf)

## Project experience

- **FPGA Video Capture:** Video acquisition using the XUPV2P and Digilent VDEC1 daughter board (ADV7183B).
- **MicroBlaze uClinux Porting:** Porting uClinux to the MicroBlaze soft-core processor on the FPGA platform.
- **PowerPC MontaVista Linux Porting:** Porting MontaVista Linux to the embedded PowerPC 405 hard-core processor.

## Development environment

Legacy Xilinx ISE / EDK platform. Reference designs may combine PowerPC 405 or MicroBlaze with FPGA peripherals and historical processor buses; the implemented system depends on the project configuration.

- [Digilent Base System Builder tutorial](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_base_system_builder.pdf)

## Board user guide

- [Digilent XUPV2P resource center](https://digilent.com/reference/programmable-logic/virtex-ii-pro/start)
- [Xilinx UG069 — XUP Virtex-II Pro Development System Hardware Reference Manual](https://digilent.com/reference/_media/reference/programmable-logic/virtex-ii-pro/xupv2p_user_guide.pdf)
