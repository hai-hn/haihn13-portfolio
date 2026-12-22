# Vivado Design Suite – FPGA Implementation and Timing Closure

[Teaching overview](../) · [Verilog HDL](../01-verilog-hdl-digital-design/) · [SystemVerilog for Functional Verification](../03-systemverilog-functional-verification/)

## Course description

An independently developed, hands-on course focused on implementing, analyzing and debugging digital hardware with the AMD Vivado Design Suite. It bridges RTL design and functional verification with practical FPGA engineering, emphasizing design constraints, timing closure, reusable IP and reproducible implementation workflows.

**Target learners:** Students and engineers pursuing FPGA design, RTL integration, hardware prototyping and digital IC engineering.  
**Prerequisites:** Digital logic, synthesizable Verilog or SystemVerilog, basic testbenches and synchronous design.  
**Tools and hardware:** AMD Vivado Design Suite, EZ-ZYNQ7 (Zynq-7000), Kria KV260 (Zynq UltraScale+), and a compatible device or simulation environment for specialized topics.  
**Suggested duration:** 174 hours (53 hours of theory and 121 hours of practical work).

## Learning outcomes

- Translate RTL into FPGA implementations with appropriate clock, reset, I/O and resource choices.
- Build reproducible projects, inspect synthesis and implementation reports, and validate physical and timing constraints.
- Review CDC structures, setup/hold timing and I/O timing; optimize critical paths without hiding violations.
- Estimate and compare FPGA power, performance, resource utilization and quality of results.
- Apply floorplanning, physical optimization, incremental implementation and other supported implementation strategies.
- Package reusable IP, integrate subsystems, and automate builds and report analysis with Tcl.
- Explain device configuration and security options, and apply ILA, VIO, JTAG-to-AXI and supported advanced debug workflows.
- Document verification, timing, implementation and hardware evidence.

## Course syllabus

### Module 1 — FPGA Architecture and Design Workflow (6 hours)
- M1L1 — FPGA versus ASIC design flow
- M1L2 — 7 Series, UltraScale and UltraScale+ device architecture
- M1L3 — LUTs, flip-flops, carry chains, BRAM and DSP resources
- M1L4 — Clocking, I/O and device selection
- M1L5 — Board planning, requirements and resource budgets
- M1L6 — RTL-to-bitstream design flow

### Module 2 — Vivado Project Setup and RTL Integration (10 hours)
- M2L1 — Project and non-project modes
- M2L2 — Device selection and board configuration
- M2L3 — Source sets, top-level modules and hierarchy
- M2L4 — Behavioral simulation and elaboration
- M2L5 — Schematic viewer, cross-probing and design analysis
- M2L6 — DRC on elaborated and implemented designs
- M2L7 — Synthesis, implementation and bitstream runs
- M2L8 — Post-synthesis and post-implementation simulation, including timing annotation where applicable

### Module 3 — RTL Synthesis and Resource Inference (8 hours)
- M3L1 — Synthesizable HDL and synthesis semantics
- M3L2 — Combinational and sequential inference
- M3L3 — Register enables and reset impacts
- M3L4 — RAM, ROM and DSP inference
- M3L5 — Synthesis attributes and hierarchy control
- M3L6 — Netlist and utilization reports
- M3L7 — Synthesis warnings and RTL coding guidelines

### Module 4 — Clocking, Reset and Clock Domain Crossing (12 hours)
- M4L1 — Clock buffers, PLLs and MMCMs
- M4L2 — Clock networks, distribution and routing
- M4L3 — Clock enables versus fabric-generated clocks
- M4L4 — Reset architecture and reset synchronization
- M4L5 — Metastability and single-bit synchronizers
- M4L6 — Pulse and multi-bit CDC
- M4L7 — Handshakes and asynchronous FIFOs
- M4L8 — Clock interaction and structural CDC analysis

### Module 5 — FPGA I/O Architecture and High-Speed Interfaces (10 hours)
- M5L1 — I/O banks, voltage standards and differential signaling
- M5L2 — SelectIO resources and I/O buffer primitives
- M5L3 — Input/output registers and programmable delay lines
- M5L4 — System-synchronous and source-synchronous interfaces
- M5L5 — Edge-aligned and center-aligned DDR capture
- M5L6 — SERDES and device-family-specific I/O resources
- M5L7 — UltraScale component mode and native BITSLICE concepts
- M5L8 — Board-level constraints and interface validation

### Module 6 — FPGA Constraints and XDC (12 hours)
- M6L1 — Pin planning and I/O standards
- M6L2 — Primary, virtual and generated clocks
- M6L3 — Input and output delay constraints
- M6L4 — Clock relationships and asynchronous clock groups
- M6L5 — False paths and multicycle paths
- M6L6 — Constraint scope, order and precedence
- M6L7 — Timing Constraints Wizard and missing constraints
- M6L8 — Constraint baselining and unconstrained path checks

### Module 7 — Static Timing Analysis (12 hours)
- M7L1 — Timing paths and clock relationships
- M7L2 — Setup, hold and recovery/removal checks
- M7L3 — Arrival time, required time and slack
- M7L4 — Clock skew, uncertainty and timing margins
- M7L5 — WNS, TNS and failing endpoints
- M7L6 — Timing summary and detailed path analysis
- M7L7 — Clock network, clock interaction and datasheet reports
- M7L8 — Timing analysis for synchronous and source-synchronous I/O

### Module 8 — Placement, Routing and Floorplanning (10 hours)
- M8L1 — Implementation flow and logical optimization
- M8L2 — Placement and routing resources
- M8L3 — Routing congestion and high-fanout nets
- M8L4 — Physical optimization
- M8L5 — Pblocks and floorplanning
- M8L6 — Pre- versus post-implementation analysis
- M8L7 — Utilization, DRC and implementation report review

### Module 9 — Timing Closure and Design Optimization (14 hours)
- M9L1 — Establishing a timing baseline
- M9L2 — Pipelining and latency trade-offs
- M9L3 — Reducing logic depth and optimizing dedicated resources
- M9L4 — Reducing net delay, fanout and reset load
- M9L5 — Register replication and retiming
- M9L6 — Clock skew and uncertainty optimization
- M9L7 — Setup and hold troubleshooting
- M9L8 — QoR assessment across implementation runs
- M9L9 — Timing sign-off and documented trade-offs

### Module 10 — Power Estimation and Optimization (10 hours)
- M10L1 — Static and dynamic FPGA power
- M10L2 — Early resource and activity estimates with XPE or PDM as supported
- M10L3 — Power reporting in Vivado
- M10L4 — Switching activity and SAIF-based power estimation
- M10L5 — Clock enables and resource-aware power optimization
- M10L6 — Comparing power estimates before and after optimization
- M10L7 — Power, performance and thermal trade-offs

### Module 11 — Advanced Implementation Techniques (12 hours)
- M11L1 — Hierarchical design flows and checkpoints
- M11L2 — Incremental implementation and reference checkpoints
- M11L3 — Engineering Change Order (ECO) flow and design consistency
- M11L4 — Physical optimization and re-entrant implementation
- M11L5 — Implementation strategies and directives
- M11L6 — Intelligent Design Runs (IDR), where supported
- M11L7 — QoR and congestion assessment
- M11L8 — Build comparison and reproducibility

### Module 12 — Reusable IP and Block Design (10 hours)
- M12L1 — IP Catalog, configuration and parameterization
- M12L2 — Custom RTL packaging and AXI4-Lite peripheral interfaces
- M12L3 — IP Integrator and block design validation
- M12L4 — Clock, reset and interface integration
- M12L5 — Processor-based subsystems and platform handoff
- M12L6 — Block design containers and core containers
- M12L7 — Shared IP repositories and remote IP management
- M12L8 — Output products and version-controlled IP

### Module 13 — FPGA Configuration and Bitstream Security (8 hours)
- M13L1 — Configuration modes and bitstream generation
- M13L2 — Power-up, startup, CRC and configuration status
- M13L3 — JTAG and nonvolatile configuration options
- M13L4 — Multi-FPGA configuration chains and gangs (conceptual)
- M13L5 — Bitstream readback restrictions
- M13L6 — Encryption and authentication by device family (conceptual)
- M13L7 — Configuration failure diagnosis and safe lab practices

### Module 14 — Advanced FPGA Hardware Debugging (14 hours)
- M14L1 — Hardware Manager and JTAG connectivity
- M14L2 — ILA and VIO cores; HDL instantiation
- M14L3 — Netlist debug insertion
- M14L4 — Debug in IP Integrator block designs
- M14L5 — Probing multiple clock domains with separate ILAs
- M14L6 — Trigger conditions and advanced trigger state machines
- M14L7 — JTAG-to-AXI transactions
- M14L8 — Remote hardware debugging
- M14L9 — Startup trigger, reset release and MMCM lock observation
- M14L10 — Tcl-based probe and trigger automation
- M14L11 — Simulation versus hardware diagnosis

### Module 15 — Vivado Tcl and Build Automation (12 hours)
- M15L1 — Tcl syntax, commands, variables and procedures
- M15L2 — Lists, regular expressions and report parsing
- M15L3 — Project-mode scripting
- M15L4 — Non-project-mode batch scripting
- M15L5 — Synthesis, implementation and report automation
- M15L6 — Tcl design queries and debug commands
- M15L7 — Error handling, logging and regression builds
- M15L8 — Revision control and reproducible releases

### Module 16 — FPGA Implementation Projects (14 hours)
- M16L1 — Counter and timer implementation
- M16L2 — PWM and GPIO peripheral integration
- M16L3 — UART register interface
- M16L4 — Dual-clock FIFO and CDC verification
- M16L5 — Pipelined datapath and timing closure
- M16L6 — AXI4-Lite IP subsystem
- M16L7 — Automated build, hardware debug and design documentation

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. FPGA Architecture and Design Workflow | 3 h | 3 h | 6 h |
| 2. Vivado Project Setup and RTL Integration | 3 h | 7 h | 10 h |
| 3. RTL Synthesis and Resource Inference | 3 h | 5 h | 8 h |
| 4. Clocking, Reset and Clock Domain Crossing | 4 h | 8 h | 12 h |
| 5. FPGA I/O Architecture and High-Speed Interfaces | 4 h | 6 h | 10 h |
| 6. FPGA Constraints and XDC | 4 h | 8 h | 12 h |
| 7. Static Timing Analysis | 4 h | 8 h | 12 h |
| 8. Placement, Routing and Floorplanning | 3 h | 7 h | 10 h |
| 9. Timing Closure and Design Optimization | 4 h | 10 h | 14 h |
| 10. Power Estimation and Optimization | 3 h | 7 h | 10 h |
| 11. Advanced Implementation Techniques | 3 h | 9 h | 12 h |
| 12. Reusable IP and Block Design | 3 h | 7 h | 10 h |
| 13. FPGA Configuration and Bitstream Security | 3 h | 5 h | 8 h |
| 14. Advanced FPGA Hardware Debugging | 4 h | 10 h | 14 h |
| 15. Vivado Tcl and Build Automation | 3 h | 9 h | 12 h |
| 16. FPGA Implementation Projects | 2 h | 12 h | 14 h |
| **Total** | **53 h** | **121 h** | **174 h** |

## Planned practical labs

The following 41 original exercise proposals map to the lab-labelled topics in the four AMD/Xilinx FPGA-VDES1–4 course specifications reviewed (January 2026 for V1, December 2024 for V2, February 2025 for V3 and V4). They are ordered by the reference coverage check, not the teaching sequence; the module column identifies where to teach each exercise. The exercise designs and deliverables are independently developed, not reproductions of vendor lab instructions.

| Lab | Module | Independent exercise | Practical task | Coverage reference |
|---|---:|---|---|---|
| L01 | M2 | Reproducible starter project | Create an EZ-ZYNQ7 counter project, add RTL and simulation sources, run a behavioral test. | V1 · project setup |
| L02 | M12 | Parameterized IP integration | Configure and instantiate a FIFO or clocking IP; inspect its hierarchy and functional behavior. | V1 · IP flow |
| L03 | M2 | Counter implementation | Constrain clock and pins, synthesize, implement and generate a bitstream; program an available board. | V1 · implementation |
| L04 | M2 | Design structure inspection | Trace a counter output through hierarchy, schematic and utilization views. | V1 · design analysis |
| L05 | M2 | Early DRC audit | Introduce and then correct a controlled design-rule issue; compare elaborated-design checks. | V1 · DRC |
| L06 | M6 | Clock constraint audit | Constrain the board oscillator, inspect generated clocks and validate timing reports. | V1 · clock constraints |
| L07 | M6 | Peripheral I/O timing | Define a virtual reference clock and input/output delays for a simple synchronous peripheral. | V1 · I/O constraints |
| L08 | M6 | Missing-constraint review | Use the constraint wizard and independent checks to resolve an unconstrained path. | V1 · constraint wizard |
| L09 | M5 | Board pin-mapping review | Use board documentation to map LEDs and buttons to supported I/O banks and standards. | V1 · pin planning |
| L10 | M10 | Early power budget | Estimate resource use and activity in a small PWM design using the supported estimation tool; record assumptions. | V1 · early power |
| L11 | M4 | Reset architecture comparison | Compare synchronous and asynchronous reset variants for resource inference and timing; use synchronized release where needed. | V2 · resets |
| L12 | M15 | Project recreation from Tcl | Build an existing RTL project from a clean directory using Tcl project commands. | V2 · project scripting |
| L13 | M15 | Non-project batch flow | Synthesize and implement a counter through ordered batch commands; save checkpoints and reports. | V2 · batch scripting |
| L14 | M4 | Clock resource exploration | Build an MMCM/PLL clocking example and inspect clock buffers and clock networks on the target device. | V2 · clock architecture |
| L15 | M12 | Block design assembly | Create a clock/reset and peripheral subsystem; validate interface connections. | V2 · IP Integrator |
| L16 | M12 | Reusable PWM IP | Package a parameterized PWM block, add it to a reusable repository and integrate it. | V2 · custom IP |
| L17 | M6 | Timing exception validation | Apply justified asynchronous clock groups or path-specific exceptions only after CDC/functional analysis; confirm affected paths. | V2 · exceptions |
| L18 | M10 | Power-aware design comparison | Compare power reports for two counter architectures with controlled activity assumptions. | V2 · power optimization |
| L19 | M14 | HDL-instantiated debug cores | Instantiate ILA/VIO cores in a PWM or counter design and capture changing signals. | V2 · HDL debug |
| L20 | M2 | Implementation timing simulation | Simulate an implemented datapath with supported timing annotation; compare to behavioral simulation. | V3 · timing simulation |
| L21 | M9 | Baseline timing review | Establish a complete constraint baseline and record timing, utilization and unresolved checks. | V3 · baselining |
| L22 | M9 | Pipeline performance trade-off | Pipeline a combinational datapath; compare latency, WNS/TNS and resource use. | V3 · pipelining |
| L23 | M3 | Resource inference comparison | Compare RTL coding styles for RAM and multiplier inference and review mapped resources. | V3 · inference |
| L24 | M5 | DDR source-synchronous interface | Model source-synchronous data and clock capture, constrain input delays and review edge/center timing; hardware optional. | V3 · DDR I/O |
| L25 | M14 | Independent clock-domain capture | Observe source and destination domains with separate ILAs in a dual-clock transfer; correlate events. | V3 · multi-clock debug |
| L26 | M4 | CDC handshake and FIFO | Exercise a handshake and asynchronous FIFO; inspect CDC reports and explain limitations of functional simulation. | V3 · synchronization |
| L27 | M15 | Version-controlled design rebuild | Track RTL, XDC and Tcl in Git; rebuild from a clean checkout without generated artifacts. | V3 · revision control |
| L28 | M10 | Activity-based power estimation | Generate switching activity from simulation and compare SAIF-based estimates against assumed activity. | V3 · dynamic power |
| L29 | M14 | Netlist-based instrumentation | Insert debug cores after synthesis and check that probe selection and implementation are valid. | V3 · netlist debug |
| L30 | M14 | Block-design debug | Instrument an AXI peripheral in IP Integrator and inspect transactions. | V3 · block design debug |
| L31 | M14 | Remote hardware debug | Use an authorized remote hardware server session to capture a counter waveform; local simulation/demo if unavailable. | V3 · remote debug |
| L32 | M11 | Incremental implementation experiment | Modify one RTL block and compare a reference-checkpoint incremental run with a full build. | V4 · incremental flow |
| L33 | M11 | Implemented-design change | Use the supported ECO flow for a small controlled netlist change; reconcile the RTL source and recheck timing. | V4 · ECO |
| L34 | M12 | Shared IP repository | Build two projects referencing a versioned shared IP directory outside the project folder. | V4 · remote IP |
| L35 | M9 | Physical optimization experiment | Compare implementation with and without a supported physical optimization option. | V4 · physical optimization |
| L36 | M9 | Clock margin experiment | Compare valid clocking configurations and inspect uncertainty, skew and crossing paths without relaxing required constraints. | V4 · clock uncertainty |
| L37 | M11 | Automated implementation strategy | Compare alternative implementation runs and use IDR where available; record timing/resource outcomes. | V4 · IDR |
| L38 | M8 | Constraint-guided floorplanning | Use Pblocks and reports to evaluate a small datapath placement change; compare congestion/timing. | V4 · floorplanning |
| L39 | M14 | Advanced ILA trigger sequence | Capture an ordered sequence of UART or FIFO events using an advanced trigger state machine. | V4 · trigger state machine |
| L40 | M14 | Automated debug setup | Create or connect probes and configure a supported debug workflow using Tcl. | V4 · debug Tcl |
| L41 | M15 | Report processing with Tcl | Use regular expressions to extract selected fields from generated reports and handle absent values. | V4 · Tcl text processing |

Coverage check: V1 — 10, V2 — 9, V3 — 12, V4 — 10; total **41 lab topics**. This is topic-level alignment only, not a verification of equivalence to the original lab manuals or evidence of completed labs.

### Additional exercises and capstone

| Exercise | Module | Practical task |
|---|---:|---|
| E01 — Device-specific SelectIO/SERDES exploration | M5 | Simulation or supported high-speed I/O board; compare 7 Series and UltraScale+ features. |
| E02 — Clock and I/O report interpretation | M7 | Use clock network, interaction and datasheet reports to review a constrained design. |
| E03 — Configuration and security review | M13 | Compare configuration modes, startup and family-specific security capabilities in a simulation or documentation-based exercise. No irreversible device provisioning. |
| E04 — JTAG-to-AXI register access | M14 | Use a supported JTAG-to-AXI debug core to access a lab peripheral; verify read/write behavior. |
| E05 — Startup debug | M14 | Capture reset release and MMCM lock using an available startup-debug feature or a local surrogate. |
| E06 — Capstone implementation | M16 | Design an original AXI4-Lite or UART-connected peripheral system and submit functional, implementation and hardware evidence. |

## Hardware and tool requirements

| Environment | Intended use |
|---|---|
| EZ-ZYNQ7 (Zynq-7000) | Core RTL, XDC, STA, clock/reset, CDC, IP integration, Tcl and supported ILA/VIO labs. |
| Kria KV260 (Zynq UltraScale+ MPSoC) | Architecture comparison and supported MPSoC clocking, IP integration and debugging. |
| ZCU104 or another compatible development platform | Specialized I/O, configuration or advanced debugging exercises requiring suitable exposed interfaces and hardware resources. |
| Simulation / documentation / controlled demonstration | Exercises that cannot safely or fully run on the available hardware, such as particular BITSLICE, multi-FPGA configuration or security cases. |

Check the chosen Vivado version, device, board I/O, licensing and feature availability before running each lab. IDR, ECO, power tools, advanced triggering, startup capture and security features vary by family/version. Do not attempt permanent security provisioning on classroom boards. Lab time is a proposed allocation that may be adjusted after hardware validation.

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

**Syllabus drafted.** The 16 modules, 41 mapped lab proposals and supplementary exercises are a planned curriculum. No claim is made that all exercises have been implemented or tested, or that they reproduce the vendor training labs. This is an independent course; Vivado is the tool used for instruction and is not a claim of AMD/Xilinx endorsement or certification.

[Back to teaching portfolio](../)
