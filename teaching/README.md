# Teaching — FPGA, SoC and Edge AI

[Portfolio](../) · [ChipLab IDE](../projects/05-chiplab-ide/) · [PDF tổng hợp](AMD-15-khoa-hoc.pdf)

## FPGA and SoC curriculum

Chọn tên khóa để đọc đề cương tiếng Việt ngay trên GitHub. Mỗi nhóm có hướng dẫn chọn khóa và mỗi khóa có bài tập gợi ý riêng.

**15 khóa · 32 ngày · 299 bài giảng · 130 lab** theo các đề cương AMD/Xilinx. Thời lượng tính theo lớp có giảng viên. Các bài tập bổ sung không tính vào số lab của AMD. Liên kết tài liệu gốc trên Drive có thể yêu cầu quyền truy cập.

### [01 · RTL và kiểm chứng](01-rtl-verification/)

| Khóa học | Mã AMD | Ngày | Bài giảng | Lab |
|---|---|---:|---:|---:|
| [Designing with Verilog](01-rtl-verification/01-designing-with-verilog/) | LANG-VERILOG | 3 | 35 | 9 |
| [Verification with SystemVerilog](01-rtl-verification/02-verification-with-systemverilog/) | LANG-SVVER | 2 | 10 | 6 |
| [Designing FPGAs Using the Vivado Design Suite 1](01-rtl-verification/03-designing-fpgas-using-the-vivado-design-suite-1/) | FPGA-VDES1 | 2 | 26 | 10 |

### [02 · Thiết kế FPGA với Vivado](02-vivado-design/)

| Khóa học | Mã AMD | Ngày | Bài giảng | Lab |
|---|---|---:|---:|---:|
| [Designing FPGAs Using the Vivado Design Suite 2](02-vivado-design/04-designing-fpgas-using-the-vivado-design-suite-2/) | FPGA-VDES2 | 2 | 25 | 9 |
| [Designing FPGAs Using the Vivado Design Suite 3](02-vivado-design/05-designing-fpgas-using-the-vivado-design-suite-3/) | FPGA-VDES3 | 2 | 22 | 12 |
| [Designing FPGAs Using the Vivado Design Suite 4](02-vivado-design/06-designing-fpgas-using-the-vivado-design-suite-4/) | FPGA-VDES4 | 2 | 26 | 10 |

### [03 · Tích hợp hệ thống Zynq](03-zynq-embedded/)

| Khóa học | Mã AMD | Ngày | Bài giảng | Lab |
|---|---|---:|---:|---:|
| [Zynq SoC System Architecture](03-zynq-embedded/07-zynq-soc-system-architecture/) | EMBD-ZSA | 2 | 28 | 10 |
| [Embedded Systems Design](03-zynq-embedded/08-embedded-systems-design/) | EMBD-HW | 2 | 20 | 10 |
| [Embedded Systems Software Design](03-zynq-embedded/09-embedded-systems-software-design/) | EMBD-SW | 3 | 20 | 12 |

### [04 · Linux nhúng và tăng tốc phần cứng](04-linux-acceleration/)

| Khóa học | Mã AMD | Ngày | Bài giảng | Lab |
|---|---|---:|---:|---:|
| [Embedded Linux Development Using Yocto](04-linux-acceleration/10-embedded-linux-development-using-yocto/) | EMBD-YOCTO | 1 | 9 | 3 |
| [High-Level Synthesis with the Vitis Unified IDE](04-linux-acceleration/11-high-level-synthesis-with-the-vitis-unified-ide/) | DSP-HLS | 2 | 23 | 13 |
| [Accelerating Applications with the Vitis Unified Software Environment](04-linux-acceleration/12-accelerating-applications-with-the-vitis-unified-software-environment/) | AI-ACCEL | 3 | 24 | 12 |

### [05 · Video và AI trên thiết bị biên](05-video-edge-ai/)

| Khóa học | Mã AMD | Ngày | Bài giảng | Lab |
|---|---|---:|---:|---:|
| [Developing Multimedia Solutions Using a Hardened VCU/VDU](05-video-edge-ai/13-developing-multimedia-solutions-using-a-hardened-vcu-vdu/) | EMBD-MMEDIA | 2 | 13 | 5 |
| [Developing AI Inference Solutions with the Vitis AI Platform](05-video-edge-ai/14-developing-ai-inference-solutions-with-the-vitis-ai-platform/) | AI-INFER | 2 | 10 | 5 |
| [Using Vision-based Applications with the Kria KV260 Vision AI Starter Kit & System-on-Module](05-video-edge-ai/15-using-vision-based-applications-with-the-kria-kv260-vision-ai-starter-kit-system-on-module/) | SOM-VISION | 2 | 8 | 4 |

## Course materials

| Course | Materials |
|---|---|
| [02 · Verilog HDL](02-verilog-hdl/) | [Verilog Books](02-verilog-hdl/Verilog%20Books/) — three textbooks and a quick reference |
| [03 · SystemVerilog](03-systemverilog/) | [SystemVerilog for Verification](03-systemverilog/SystemVerilog%20for%20Verification.pdf) and a functional coverage exercise |

## A classroom example

**Can a coverage report show 100% while a transition is still missing?** In the [ChipLab demonstration](../projects/05-chiplab-ide/), the first sequence visits states 0, 1 and 2. The second visits the same values in a different order. Ask students to find the first direct transition from 0 to 2 and decide which coverage bin would detect it.

[![ChipLab waveform showing two different orders of the same three state values](../projects/05-chiplab-ide/images/wave.png)](03-systemverilog/)
