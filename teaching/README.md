# Teaching FPGA, SoC and Embedded Systems

[Portfolio](../) · [Lab materials](labs/) · [ChipLab IDE](../projects/05-chiplab-ide/)

I teach digital design and semiconductor IC design through hands-on FPGA projects. Students start with Verilog RTL and simulation, then move to SystemVerilog verification, FPGA implementation in Vivado, and hardware/software integration on Zynq.

## What students build and verify

| Topic | Lab work |
|---|---|
| RTL design | Implement Verilog modules for interfaces such as UART, SPI, and I²C, then simulate and deploy designs on FPGA boards. |
| Functional verification | Build SystemVerilog testbenches for FIFOs, interrupt controllers, and DMA. Use functional coverage to check which behaviors the tests exercised. |
| Zynq SoC integration | Connect custom RTL to the Arm processing system through AXI, use Vitis to exercise peripherals, and debug the design on hardware. |

## Classroom example

**Can a test visit every state and still miss a transition?** Compare `0 → 1 → 2` with `0 → 2 → 1`. Both sequences hit the same three state values. Only the second hits the direct transition `0 → 2`. In the exercise, students predict the hits, define separate state and transition bins, and compare the coverage reports.

[Open the SystemVerilog exercise](03-systemverilog-functional-verification/#existing-classroom-exercise-functional-coverage) · [See the ChipLab simulation workflow](../projects/05-chiplab-ide/)

[![ChipLab waveform comparing two sequences of the same three state values](../projects/05-chiplab-ide/images/wave.png)](03-systemverilog-functional-verification/)

## FPGA and SoC curriculum

The catalog includes proposed course syllabi alongside **15 Vietnamese course outlines** based on AMD/Xilinx training materials. The source outlines list **32 instructor-led days, 299 lectures, and 130 labs**. Additional exercises in this portfolio are counted separately. Some original materials on Drive may require access.

### [01 · Verilog HDL – Digital Design and FPGA Fundamentals](01-verilog-hdl-digital-design/)

[View the 10-module course outline](01-verilog-hdl-digital-design/) · [Verilog Quick Reference](01-verilog-hdl-digital-design/Books/VerilogQuickRef.pdf) · [Reference books](01-verilog-hdl-digital-design/Books/)

### [02 · RTL design and verification](02-rtl-verification/)

| Course | AMD code | Days | Lectures | Lab |
|---|---|---:|---:|---:|
| [Designing with Verilog](02-rtl-verification/01-designing-with-verilog/) | LANG-VERILOG | 3 | 35 | 9 |
| [Verification with SystemVerilog](02-rtl-verification/02-verification-with-systemverilog/) | LANG-SVVER | 2 | 10 | 6 |

### [03 · SystemVerilog for Functional Verification](03-systemverilog-functional-verification/)

[View the 12-module course outline](03-systemverilog-functional-verification/) · [Reference book](03-systemverilog-functional-verification/SystemVerilog%20for%20Verification.pdf) · [Functional coverage exercise](03-systemverilog-functional-verification/#existing-classroom-exercise-functional-coverage)

### [04 · Vivado Design Suite](04-vivado-design-suite/)

| Course | AMD code | Days | Lectures | Lab |
|---|---|---:|---:|---:|
| [Designing FPGAs Using the Vivado Design Suite 1](04-vivado-design-suite/03-designing-fpgas-using-the-vivado-design-suite-1/) | FPGA-VDES1 | 2 | 26 | 10 |
| [Designing FPGAs Using the Vivado Design Suite 2](04-vivado-design-suite/04-designing-fpgas-using-the-vivado-design-suite-2/) | FPGA-VDES2 | 2 | 25 | 9 |
| [Designing FPGAs Using the Vivado Design Suite 3](04-vivado-design-suite/05-designing-fpgas-using-the-vivado-design-suite-3/) | FPGA-VDES3 | 2 | 22 | 12 |
| [Designing FPGAs Using the Vivado Design Suite 4](04-vivado-design-suite/06-designing-fpgas-using-the-vivado-design-suite-4/) | FPGA-VDES4 | 2 | 26 | 10 |

### [05 · Zynq system integration](05-zynq-embedded/)

| Course | AMD code | Days | Lectures | Lab |
|---|---|---:|---:|---:|
| [Zynq SoC System Architecture](05-zynq-embedded/07-zynq-soc-system-architecture/) | EMBD-ZSA | 2 | 28 | 10 |
| [Embedded Systems Design](05-zynq-embedded/08-embedded-systems-design/) | EMBD-HW | 2 | 20 | 10 |
| [Embedded Systems Software Design](05-zynq-embedded/09-embedded-systems-software-design/) | EMBD-SW | 3 | 20 | 12 |

### [06 · Embedded Linux and hardware acceleration](06-linux-acceleration/)

| Course | AMD code | Days | Lectures | Lab |
|---|---|---:|---:|---:|
| [Embedded Linux Development Using Yocto](06-linux-acceleration/10-embedded-linux-development-using-yocto/) | EMBD-YOCTO | 1 | 9 | 3 |
| [High-Level Synthesis with the Vitis Unified IDE](06-linux-acceleration/11-high-level-synthesis-with-the-vitis-unified-ide/) | DSP-HLS | 2 | 23 | 13 |
| [Accelerating Applications with the Vitis Unified Software Environment](06-linux-acceleration/12-accelerating-applications-with-the-vitis-unified-software-environment/) | AI-ACCEL | 3 | 24 | 12 |

### [07 · Video and Edge AI](07-video-edge-ai/)

| Course | AMD code | Days | Lectures | Lab |
|---|---|---:|---:|---:|
| [Developing Multimedia Solutions Using a Hardened VCU/VDU](07-video-edge-ai/13-developing-multimedia-solutions-using-a-hardened-vcu-vdu/) | EMBD-MMEDIA | 2 | 13 | 5 |
| [Developing AI Inference Solutions with the Vitis AI Platform](07-video-edge-ai/14-developing-ai-inference-solutions-with-the-vitis-ai-platform/) | AI-INFER | 2 | 10 | 5 |
| [Using Vision-based Applications with the Kria KV260 Vision AI Starter Kit & System-on-Module](07-video-edge-ai/15-using-vision-based-applications-with-the-kria-kv260-vision-ai-starter-kit-system-on-module/) | SOM-VISION | 2 | 8 | 4 |
