# Vivado Design Suite

[Teaching overview](../)

## Course overview

A four-course AMD/Xilinx FPGA design training track covering the workflow from RTL to hardware implementation, reusable IP, timing constraints and timing closure. The individual outlines retain the original course codes and source references.

| Course | AMD/Xilinx code | Days | Lectures | Labs |
|---|---|---:|---:|---:|
| [Designing FPGAs Using the Vivado Design Suite 1](03-designing-fpgas-using-the-vivado-design-suite-1/) | FPGA-VDES1 | 2 | 26 | 10 |
| [Designing FPGAs Using the Vivado Design Suite 2](04-designing-fpgas-using-the-vivado-design-suite-2/) | FPGA-VDES2 | 2 | 25 | 9 |
| [Designing FPGAs Using the Vivado Design Suite 3](05-designing-fpgas-using-the-vivado-design-suite-3/) | FPGA-VDES3 | 2 | 22 | 12 |
| [Designing FPGAs Using the Vivado Design Suite 4](06-designing-fpgas-using-the-vivado-design-suite-4/) | FPGA-VDES4 | 2 | 26 | 10 |
| **Total** | | **8** | **99** | **41** |

## Learning path

### Vivado Design Suite 1 — RTL to FPGA implementation
- Project setup, device selection, pin and clock constraints.
- Design rule checks (DRC), synthesis, implementation and static timing analysis (STA).
- Suggested exercise: implement a counter on EZ-ZYNQ7, review XDC and timing reports.

### Vivado Design Suite 2 — Synchronous design and reusable IP
- Clock resources, reset design and synchronous design practices.
- Tcl-based project automation, IP packaging and IP Integrator.
- Suggested exercise: package a PWM controller as IP and recreate the project using Tcl.

### Vivado Design Suite 3 — Constraints and timing analysis
- Clock and I/O timing constraints, system-synchronous and source-synchronous interfaces.
- Timing path analysis and the effect of RTL coding on synthesis.
- Suggested exercise: audit clock and I/O constraints and identify unconstrained paths.

### Vivado Design Suite 4 — Timing closure
- Timing reports, logic and routing delay, clock skew and uncertainty.
- Pipelining, floorplanning and implementation strategies.
- Suggested exercise: compare WNS, TNS, resource utilization and pipeline latency across implementation runs.

## Prerequisites

- [Verilog HDL – Digital Design and FPGA Fundamentals](../01-verilog-hdl-digital-design/).
- Basic digital design, RTL simulation and FPGA concepts; later courses build on the earlier levels.

## References and status

These are summaries of AMD/Xilinx training course specifications, with proposed classroom exercises. The durations and lesson/lab counts come from the existing course outlines; they are not a claim of AMD certification or completion of all training. Course-specific Vivado versions and source links are retained in each outline.

[Back to teaching portfolio](../)
