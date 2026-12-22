# Verilog HDL – Digital Design and FPGA Fundamentals

**Course outline | RTL design, simulation, synthesis and FPGA implementation**

This course introduces digital hardware design using Verilog HDL, from combinational and sequential logic to reusable RTL modules, functional simulation, FPGA synthesis and hands-on system integration.

**Target learners:** Students and engineers preparing for FPGA development, digital IC design or RTL engineering.  
**Recommended tools:** AMD Vivado simulator and synthesis tools.  
**Practical platform:** FPGA development boards, including the EZ-ZYNQ7 where available.  
**Suggested duration:** 98 hours (36 hours of theory and 62 hours of practical work).

> This is a **proposed syllabus**, not a claim that all course materials and laboratory exercises have already been published.

## Learning outcomes

By the end of the course, learners should be able to:
- Describe digital design and ASIC/FPGA implementation workflows.
- Write synthesizable Verilog RTL for combinational and sequential logic.
- Design finite-state machines, parameterized modules, memories and basic interfaces.
- Create simulation testbenches and debug waveforms.
- Run synthesis, apply basic timing constraints and program an FPGA.
- Integrate and document a small digital system.

## Course syllabus

### Module 1 — Introduction to Digital Design (6 hours)
- M1L1 — Introduction to Digital Systems
- M1L2 — Number Systems and Binary Arithmetic
- M1L3 — Boolean Algebra and Logic Gates
- M1L4 — Combinational and Sequential Logic
- M1L5 — ASIC and FPGA Design Flow
- M1L6 — Introduction to EDA Tools and Vivado

### Module 2 — Verilog HDL Fundamentals (8 hours)
- M2L1 — Introduction to Verilog HDL
- M2L2 — Module Structure and Port Declaration
- M2L3 — Data Types, Nets and Variables
- M2L4 — Operators and Expressions
- M2L5 — Gate-Level Modeling
- M2L6 — Dataflow Modeling
- M2L7 — Behavioral Modeling
- M2L8 — Structural and Hierarchical Modeling

### Module 3 — Combinational Logic Design (8 hours)
- M3L1 — Multiplexers and Demultiplexers
- M3L2 — Encoders and Decoders
- M3L3 — Comparators
- M3L4 — Adders and Subtractors
- M3L5 — Arithmetic Logic Unit (ALU)
- M3L6 — Conditional Statements: If-Else and Case
- M3L7 — Latch Inference and Combinational Design Guidelines

### Module 4 — Sequential Logic Design (8 hours)
- M4L1 — Latches and Flip-Flops
- M4L2 — Registers and Shift Registers
- M4L3 — Synchronous and Asynchronous Reset
- M4L4 — Counters and Timers
- M4L5 — Blocking and Nonblocking Assignments
- M4L6 — Clock Enable and Clock Divider
- M4L7 — Sequential RTL Design Guidelines

### Module 5 — Finite State Machines (6 hours)
- M5L1 — Introduction to Finite State Machines
- M5L2 — Moore and Mealy Machines
- M5L3 — State Diagram and State Transition Table
- M5L4 — FSM Implementation in Verilog
- M5L5 — State Encoding: Binary, One-Hot and Gray
- M5L6 — FSM Design and Debugging

### Module 6 — Advanced Verilog RTL Design (10 hours)
- M6L1 — Parameters and Localparams
- M6L2 — Parameterized Module Design
- M6L3 — Generate Statements
- M6L4 — Functions and Tasks
- M6L5 — Memory Arrays
- M6L6 — ROM and RAM Design
- M6L7 — Synchronous FIFO
- M6L8 — Synthesizable and Non-Synthesizable Constructs

### Module 7 — Verilog Simulation and Verification (10 hours)
- M7L1 — Introduction to Functional Verification
- M7L2 — Verilog Testbench Structure
- M7L3 — Clock and Reset Generation
- M7L4 — Stimulus Generation
- M7L5 — Simulation System Tasks
- M7L6 — Self-Checking Testbench
- M7L7 — File-Based Stimulus and Data Logging
- M7L8 — Waveform Analysis and RTL Debugging

### Module 8 — FPGA Implementation and Timing (10 hours)
- M8L1 — FPGA Architecture: LUT, FF, BRAM and DSP
- M8L2 — RTL Synthesis
- M8L3 — FPGA Design Constraints (XDC)
- M8L4 — Placement and Routing
- M8L5 — Setup Time and Hold Time
- M8L6 — Introduction to Static Timing Analysis (STA)
- M8L7 — Introduction to Clock Domain Crossing (CDC)
- M8L8 — Bitstream Generation and FPGA Programming
- M8L9 — Hardware Debugging with Vivado ILA

### Module 9 — Digital Interface Design (16 hours)
- M9L1 — GPIO Interface
- M9L2 — Button Debouncing
- M9L3 — PWM Controller
- M9L4 — UART Transmitter and Receiver
- M9L5 — SPI Master Controller
- M9L6 — I2C Master Controller
- M9L7 — Seven-Segment Display Controller
- M9L8 — WS2812B LED Controller

### Module 10 — FPGA Design Projects (16 hours)
- M10L1 — Digital Clock
- M10L2 — Traffic Light Controller
- M10L3 — UART-Based Register Access
- M10L4 — SPI Peripheral Interface
- M10L5 — I2C LCD Display Controller
- M10L6 — FPGA-Based Digital System Integration
- M10L7 — Final Project and Technical Documentation

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. Digital Design | 4 h | 2 h | 6 h |
| 2. Verilog Fundamentals | 4 h | 4 h | 8 h |
| 3. Combinational Logic | 4 h | 4 h | 8 h |
| 4. Sequential Logic | 4 h | 4 h | 8 h |
| 5. FSM | 2 h | 4 h | 6 h |
| 6. Advanced RTL | 4 h | 6 h | 10 h |
| 7. Verification | 4 h | 6 h | 10 h |
| 8. FPGA Implementation | 4 h | 6 h | 10 h |
| 9. Digital Interfaces | 4 h | 12 h | 16 h |
| 10. Projects | 2 h | 14 h | 16 h |
| **Total** | **36 h** | **62 h** | **98 h** |

## Reference materials

The [Books](Books/) directory currently contains selected PDF references and a Verilog quick-reference document. Their inclusion does not imply original authorship or an open redistribution license. For public distribution, copyright and permissions should be reviewed.

## Course status

**Syllabus drafted.** Slides, exercises, quizzes and project handouts may be added incrementally. This folder currently serves as a course outline and a reference library rather than a complete published training package.

[Back to teaching portfolio](../)
