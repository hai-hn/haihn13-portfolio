# Teaching FPGA, SoC and Embedded Systems

[Portfolio](../) · [Lab materials](labs/) · [ChipLab IDE](../projects/05-chiplab-ide/)

I teach digital design and semiconductor IC design through hands-on FPGA projects. Students start with Verilog RTL and simulation, then move to SystemVerilog verification, FPGA implementation in Vivado, and hardware/software integration on Zynq.

## Professional teaching experience

[**FPT Jetking — Higher Diploma in Chip Design**](fpt-jetking-chip-design/) · Lecturer, 2024–Present

A two-year, four-semester chip design program covering electronics, digital design, HDL/EDA, FPGA, verification and SoC design. My teaching and mentoring focus is on practical FPGA design, functional verification and embedded systems.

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

The curriculum contains independently developed course syllabi spanning RTL design, functional verification, FPGA implementation, SoC integration, embedded Linux, hardware acceleration and edge AI. The planned labs and projects will be developed and validated progressively.

### [01 · Verilog HDL – Digital Design and FPGA Fundamentals](01-verilog-hdl-digital-design/)

[View the 10-module course outline](01-verilog-hdl-digital-design/) · [Verilog Quick Reference](01-verilog-hdl-digital-design/Books/VerilogQuickRef.pdf) · [Reference books](01-verilog-hdl-digital-design/Books/)

### [03 · SystemVerilog for Functional Verification](03-systemverilog-functional-verification/)

[View the 12-module course outline](03-systemverilog-functional-verification/) · [Reference book](03-systemverilog-functional-verification/SystemVerilog%20for%20Verification.pdf) · [Functional coverage exercise](03-systemverilog-functional-verification/#existing-classroom-exercise-functional-coverage)

### [04 · Vivado Design Suite – FPGA Implementation and Timing Closure](04-vivado-design-suite/)

[View the 16-module course outline](04-vivado-design-suite/) · 41 planned labs covering FPGA implementation, XDC, STA, timing closure, power, advanced implementation, IP integration, Tcl and debugging.

### [05 · Zynq SoC Architecture and Embedded Systems Design](05-zynq-embedded/)

[View the 16-module course outline](05-zynq-embedded/) · 40 planned labs covering PS/PL integration, AXI, interrupts, DMA, Vitis, BSP, boot and system-level debugging.

### [06 · Embedded Linux and FPGA Hardware Acceleration](06-linux-acceleration/)

[View the 16-module course outline](06-linux-acceleration/) · 42 planned labs covering Linux images, Yocto, board support, device tree, drivers, DMA, HLS, Vitis acceleration, XRT and performance profiling.

### [07 · FPGA Video Processing and Edge AI Systems](07-video-edge-ai/)

[View the 16-module course outline](07-video-edge-ai/) · 40 planned labs covering camera interfaces, FPGA image processing, display, codecs, Linux multimedia, GStreamer, quantization, DPU inference and Kria KV260.
