# Vivado Design Suite – FPGA Implementation and Timing Closure

[Teaching overview](../) · [Verilog HDL](../01-verilog-hdl-digital-design/) · [SystemVerilog for Functional Verification](../03-systemverilog-functional-verification/)

## Course description

An independently developed, hands-on course focused on implementing, analyzing and debugging digital hardware with the AMD Vivado Design Suite. It bridges RTL design and functional verification with practical FPGA engineering, emphasizing design constraints, timing closure, reusable IP and reproducible implementation workflows.

**Target learners:** Students and engineers pursuing FPGA design, RTL integration, hardware prototyping and digital IC engineering.  
**Prerequisites:** Digital logic, synthesizable Verilog or SystemVerilog, basic testbenches and synchronous design.  
**Tools and hardware:** AMD Vivado Design Suite, EZ-ZYNQ7 or a comparable FPGA development board.  
**Suggested duration:** 106 hours (36 hours of theory and 70 hours of practical work).

## Learning outcomes

- Translate a digital design into an FPGA implementation with appropriate resource and clocking choices.
- Configure Vivado projects, synthesize RTL and interpret resource inference and DRC reports.
- Define and validate XDC timing and physical constraints.
- Analyze setup and hold timing, identify critical paths and evaluate timing closure solutions.
- Apply safe clock/reset and CDC design practices, including structural CDC review.
- Create reusable IP and integrate custom RTL with block designs.
- Automate builds and reporting with Tcl; program hardware and debug with ILA and VIO.
- Document implementation evidence, including functional tests, timing results, utilization and hardware measurements.

## Course syllabus

### Module 1 — FPGA Architecture and Design Workflow (6 hours)
- M1L1 — FPGA versus ASIC design flow
- M1L2 — LUTs, flip-flops, carry chains, BRAM and DSP resources
- M1L3 — Clocking and I/O resources
- M1L4 — RTL-to-bitstream workflow
- M1L5 — Design requirements and resource budgets
- M1L6 — Creating an implementation plan

### Module 2 — Vivado Project Setup and RTL Integration (6 hours)
- M2L1 — Project and non-project modes
- M2L2 — Device selection and board configuration
- M2L3 — Source files, top-level modules and hierarchy
- M2L4 — Simulation and elaborated design
- M2L5 — Synthesis and implementation runs
- M2L6 — Project organization and reproducibility

### Module 3 — RTL Synthesis and Resource Inference (8 hours)
- M3L1 — Synthesizable HDL and synthesis semantics
- M3L2 — Combinational and sequential logic inference
- M3L3 — Register enables and resets
- M3L4 — RAM, ROM and DSP inference
- M3L5 — Synthesis attributes and hierarchy control
- M3L6 — Reviewing netlists and utilization reports
- M3L7 — Synthesis warnings and common RTL issues

### Module 4 — Clocking, Reset and Clock Domain Crossing (10 hours)
- M4L1 — Clock buffers, PLLs and MMCMs
- M4L2 — Clock enables versus fabric-generated clocks
- M4L3 — Reset architecture and reset synchronization
- M4L4 — Metastability and two-flop synchronizers
- M4L5 — Pulse and multi-bit clock domain crossings
- M4L6 — Handshakes and asynchronous FIFOs
- M4L7 — CDC analysis and debugging

### Module 5 — FPGA Constraints and XDC (10 hours)
- M5L1 — Pin assignment and I/O standards
- M5L2 — Primary and generated clocks
- M5L3 — Input and output delay constraints
- M5L4 — Clock relationships and asynchronous clock groups
- M5L5 — False paths and multicycle paths
- M5L6 — Constraint scope, precedence and validation
- M5L7 — Unconstrained path detection

### Module 6 — Static Timing Analysis (10 hours)
- M6L1 — Timing paths and clock relationships
- M6L2 — Setup and hold analysis
- M6L3 — Arrival time, required time and slack
- M6L4 — Clock skew, uncertainty and timing margins
- M6L5 — WNS, TNS and failing endpoints
- M6L6 — Reading detailed timing reports
- M6L7 — Identifying logic- and routing-dominated paths

### Module 7 — Placement, Routing and Physical Implementation (8 hours)
- M7L1 — Implementation flow and design rule checks
- M7L2 — Optimization and placement
- M7L3 — Routing resources and congestion
- M7L4 — Physical optimization
- M7L5 — Floorplanning and Pblocks
- M7L6 — Reviewing implementation and power reports

### Module 8 — Timing Closure and Design Optimization (12 hours)
- M8L1 — Timing closure methodology
- M8L2 — Pipelining and latency trade-offs
- M8L3 — Reducing combinational logic depth
- M8L4 — Fanout and reset optimization
- M8L5 — Register replication and retiming
- M8L6 — Resource and placement trade-offs
- M8L7 — Setup and hold troubleshooting
- M8L8 — Comparing timing and utilization across builds

### Module 9 — Reusable IP and Block Design (8 hours)
- M9L1 — IP Catalog and parameterization
- M9L2 — Packaging custom RTL as IP
- M9L3 — IP Integrator and block designs
- M9L4 — Connecting clocks, resets and interfaces
- M9L5 — AXI4-Lite peripheral integration
- M9L6 — Validating block designs and generating output products
- M9L7 — Versioning reusable IP

### Module 10 — Vivado Tcl and Build Automation (8 hours)
- M10L1 — Tcl essentials for FPGA workflows
- M10L2 — Creating projects from scripts
- M10L3 — Automating synthesis and implementation
- M10L4 — Automating report generation
- M10L5 — Batch runs and regression builds
- M10L6 — Version control and reproducible releases

### Module 11 — FPGA Programming and Hardware Debugging (8 hours)
- M11L1 — Bitstream generation and configuration
- M11L2 — JTAG and Hardware Manager
- M11L3 — Integrated Logic Analyzer (ILA)
- M11L4 — Virtual Input/Output (VIO)
- M11L5 — Trigger design and waveform capture
- M11L6 — Debugging simulation-versus-hardware differences
- M11L7 — Hardware validation and documentation

### Module 12 — FPGA Implementation Projects (12 hours)
- M12L1 — Counter and timer implementation
- M12L2 — PWM controller as reusable IP
- M12L3 — UART-based peripheral integration
- M12L4 — Dual-clock FIFO and CDC analysis
- M12L5 — Pipelined datapath and timing closure
- M12L6 — Automated Tcl build and hardware debug
- M12L7 — Final design review and technical documentation

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. FPGA Architecture and Design Workflow | 3 h | 3 h | 6 h |
| 2. Vivado Project Setup and RTL Integration | 2 h | 4 h | 6 h |
| 3. RTL Synthesis and Resource Inference | 3 h | 5 h | 8 h |
| 4. Clocking, Reset and Clock Domain Crossing | 4 h | 6 h | 10 h |
| 5. FPGA Constraints and XDC | 4 h | 6 h | 10 h |
| 6. Static Timing Analysis | 4 h | 6 h | 10 h |
| 7. Placement, Routing and Physical Implementation | 3 h | 5 h | 8 h |
| 8. Timing Closure and Design Optimization | 4 h | 8 h | 12 h |
| 9. Reusable IP and Block Design | 3 h | 5 h | 8 h |
| 10. Vivado Tcl and Build Automation | 2 h | 6 h | 8 h |
| 11. FPGA Programming and Hardware Debugging | 2 h | 6 h | 8 h |
| 12. FPGA Implementation Projects | 2 h | 10 h | 12 h |
| **Total** | **36 h** | **70 h** | **106 h** |

## Planned practical labs

| Lab | Design | Practical skills |
|---|---|---|
| Lab 01 | EZ-ZYNQ7 counter | RTL-to-bitstream flow, pin and clock constraints |
| Lab 02 | ALU and multiplier | LUT/DSP inference and utilization comparison |
| Lab 03 | RAM and FIFO | BRAM inference and synthesis reports |
| Lab 04 | Dual-clock data transfer | CDC structures and report review |
| Lab 05 | Synchronous I/O interface | XDC input/output constraints and timing validation |
| Lab 06 | Pipelined datapath | Setup timing and WNS/TNS comparison |
| Lab 07 | Congested or failing implementation | Analyze reports and evaluate placement/RTL changes |
| Lab 08 | PWM peripheral | Package custom RTL IP and integrate it in a block design |
| Lab 09 | UART/GPIO peripheral | AXI4-Lite integration and functional simulation |
| Lab 10 | Reproducible FPGA build | Tcl automation of synthesis, implementation and reports |
| Lab 11 | Hardware debugger | ILA/VIO capture, trigger configuration and validation |
| Lab 12 | Capstone design | RTL, testbench, XDC, timing, utilization and hardware demonstration |

## Implementation workflow

```mermaid
flowchart TD
    R[Design requirements] --> RTL[RTL design and simulation]
    RTL --> S[Synthesis]
    X[XDC constraints] --> S
    X --> I[Placement and routing]
    S --> I
    I --> A[Timing and implementation review]
    A --> Q{Requirements met?}
    Q -- No --> O[Review RTL, constraints and implementation]
    O --> RTL
    Q -- Yes --> B[Bitstream and programming]
    B --> D[Hardware validation and ILA debug]
    D --> E[Design documentation]
```

## Final project deliverables

- Design specification, architecture and RTL source code.
- Functional simulation and self-checking testbench.
- Pin, clock and timing constraints.
- Synthesis and implementation reports, including utilization, WNS and TNS.
- CDC review where multiple clock domains are used.
- Tcl build script and hardware demonstration results.
- Technical report explaining design decisions and trade-offs.

## Course status

**Syllabus drafted.** The labs and final project listed above are proposed curriculum items, not a claim that every lesson or exercise has already been published. This is an independent course; Vivado is the tool used for instruction and is not a claim of AMD/Xilinx endorsement or certification.

[Back to teaching portfolio](../)
