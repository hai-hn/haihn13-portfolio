# Processor and SoC Architecture

Selected processor and SoC architecture notes connecting hardware organization, interfaces, memory and embedded software to my engineering, academic and teaching experience. These are concise functional references rather than a general architecture textbook.

| Manufacturer | Platform | Experience / context |
| --- | --- | --- |
| AMD / Xilinx | [MicroBlaze](amd-xilinx/microblaze/) | Academic research — Spartan-3E, MicroBlaze and uClinux. |
| AMD / Xilinx | [MicroBlaze V](amd-xilinx/microblaze-v/) | Planned RISC-V soft-core study and curriculum extension; no completed implementation claimed. |
| AMD / Xilinx | [Zynq-7000](amd-xilinx/zynq-7000/) | FPGA SoC development and hardware/software integration using Zynq platforms. |
| AMD / Xilinx | [Zynq UltraScale+ MPSoC](amd-xilinx/zynq-ultrascale-mpsoc/) | SmartCamera / KV260 Edge AI development, including Yocto Linux and DPU integration. |
| Analog Devices | [ADSP-2181](analog-devices/adsp-2181/) | Undergraduate thesis — digital signal processing with ADSP-2181 and AD73322. Original thesis and implementation evidence are not yet published. |
| Analog Devices | [Blackfin ADSP-BF533](analog-devices/blackfin-bf533/) | Blackfin embedded IP PBX — uClinux port/build and Asterisk integration. BF533 is the processor reference; exact fitted device and board revision are pending verification. |
| HiSilicon | [HiSilicon Hi3520D](hisilicon/hi3520d/) | [DVR demo board](../../development-boards/hi3520d/) · Video capture, H.264 recording and display. |
| HiSilicon | [HiSilicon Hi3519E](hisilicon/hi3519e/) | Prior camera system engineering and redesign experience; exact silicon suffix and personal implementation scope need confirmation. |
| STMicroelectronics | [STM32](stmicroelectronics/stm32/) | Embedded systems teaching and hands-on training. STM32H7 study reference — NUCLEO-H743ZI2. |
| Texas Instruments | [TI AM335x Sitara](texas-instruments/am335x/) | BeagleBone Black with the TI AM3358 Sitara processor. |

## Architecture comparison

| Platform | Processor class | Core integration focus |
|---|---|---|
| ADSP-2181 | Fixed-point DSP | Sampled data, serial audio and DSP memory paths |
| Blackfin BF533 | Embedded DSP / processor | Voice data, SPORT, DMA and embedded software |
| Classic MicroBlaze | FPGA soft-core CPU | Configurable processor subsystem and embedded Linux research |
| MicroBlaze V | RISC-V FPGA soft-core CPU | Configurable RISC-V processor and heterogeneous PS/PL study |
| AM335x | ARM application processor | Linux, DDR and board-level embedded system integration |
| STM32H7 | Cortex-M microcontroller | Real-time peripherals, DMA and firmware |
| Zynq-7000 | ARM + programmable logic | PS/PL interconnect, AXI, DMA and custom IP |
| Zynq UltraScale+ MPSoC | Heterogeneous MPSoC + PL | Application/real-time processors, multimedia and accelerator platforms |
| HiSilicon video SoCs | Video application platforms | Camera and recording/display system paths; exact revision verification required |

## Publication scope

Manufacturer documents are linked rather than redistributed. Device architecture does not establish that every feature was used in an individual project. Original project evidence, exact board configurations and measured results are added only after review. Academic and teaching experience are distinguished from product development.
