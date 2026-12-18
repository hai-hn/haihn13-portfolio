# Teaching — FPGA, SoC and Edge AI

[Portfolio](../) · [ChipLab IDE](../projects/05-chiplab-ide/)

## FPGA and SoC curriculum

**[Từ thiết kế RTL đến ứng dụng AI trên FPGA](AMD-15-khoa-hoc.pdf)** · Vietnamese guide · 6 pages

I organized 15 AMD/Xilinx course specifications into five learning paths. The guide pairs each course with a suggested exercise, from checking a UART frame in simulation to measuring video latency on a Kria KV260.

| Learning path | Course codes | Days | Lectures | Labs |
|---|---|---:|---:|---:|
| RTL design and verification | LANG-VERILOG, LANG-SVVER, FPGA-VDES1 | 7 | 71 | 25 |
| FPGA design with Vivado | FPGA-VDES2, FPGA-VDES3, FPGA-VDES4 | 6 | 73 | 31 |
| Zynq system integration | EMBD-ZSA, EMBD-HW, EMBD-SW | 7 | 68 | 32 |
| Embedded Linux and acceleration | EMBD-YOCTO, DSP-HLS, AI-ACCEL | 6 | 56 | 28 |
| Video and Edge AI | EMBD-MMEDIA, AI-INFER, SOM-VISION | 6 | 31 | 14 |
| **Total** | **15 courses** | **32** | **299** | **130** |

The totals reflect the original course specifications. The suggested exercises are separate teaching ideas. Links to the original PDFs require access to the source files on Google Drive.

## Course materials

| Course | Materials |
|---|---|
| [02 · Verilog HDL](02-verilog-hdl/) | [Verilog Books](02-verilog-hdl/Verilog%20Books/) — three textbooks and a quick reference |
| [03 · SystemVerilog](03-systemverilog/) | [SystemVerilog for Verification](03-systemverilog/SystemVerilog%20for%20Verification.pdf) and a functional coverage exercise |

## A classroom example

**Can a coverage report show 100% while a transition is still missing?** In the [ChipLab demonstration](../projects/05-chiplab-ide/), the first sequence visits states 0, 1 and 2. The second visits the same values in a different order. Ask students to find the first direct transition from 0 to 2 and decide which coverage bin would detect it.

[![ChipLab waveform showing two different orders of the same three state values](../projects/05-chiplab-ide/images/wave.png)](03-systemverilog/)
