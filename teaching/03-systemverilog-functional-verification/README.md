# SystemVerilog for Functional Verification

**Course outline | RTL verification, object-oriented testbenches, assertions and coverage**

[Teaching overview](../) · [Prerequisite: Verilog HDL – Digital Design and FPGA Fundamentals](../01-verilog-hdl-digital-design/) · [Recorded ChipLab example](../../projects/05-chiplab-ide/)

## Course description

This course builds on Verilog RTL design and introduces functional verification with pure SystemVerilog. Learners progress from directed tests and language fundamentals to transaction-based verification, constrained random stimulus, self-checking testbenches, assertions and functional coverage. UVM is intentionally reserved for a separate follow-on course.

**Target learners:** Students and engineers preparing for digital IC design, FPGA development and functional verification.  
**Prerequisites:** Digital logic, Verilog RTL, FSMs and basic simulation.  
**Suggested duration:** 124 hours (46 hours of theory and 78 hours of practical work).  
**Recommended tools:** Vivado Simulator and ChipLab IDE where supported; Questa or VCS may be used for advanced exercises, depending on availability. Check simulator and license support for each feature, particularly constrained randomization, SVA and functional coverage.

## Learning outcomes

- Develop verification plans and translate design requirements into test scenarios.
- Use SystemVerilog RTL constructs, data types, interfaces and clocking blocks.
- Build object-oriented, transaction-based, reusable verification components using pure SystemVerilog.
- Generate reproducible constrained random stimulus and coordinate concurrent testbench processes.
- Develop reference models, scoreboards and self-checking testbenches.
- Write assertions and measure functional coverage against verification goals.
- Verify memories, FIFOs, peripheral interfaces and bus protocols; use regression automation and document verification results.
- Establish a foundation for UVM and advanced SoC verification.

## Course syllabus

### Module 1 — Introduction to Functional Verification (6 hours)
- M1L1 — Introduction to Functional Verification
- M1L2 — Design and Verification Flow
- M1L3 — Design Under Test (DUT)
- M1L4 — Directed and Random Testing
- M1L5 — Verification Plan and Test Plan
- M1L6 — Introduction to SystemVerilog
- M1L7 — Differences Between Verilog and SystemVerilog

### Module 2 — SystemVerilog Language Fundamentals (8 hours)
- M2L1 — Two-State and Four-State Data Types
- M2L2 — Logic, Bit and Integer Data Types
- M2L3 — Packed and Unpacked Arrays
- M2L4 — Dynamic Arrays
- M2L5 — Associative Arrays
- M2L6 — Queues
- M2L7 — Structures, Unions and Enumerations
- M2L8 — Typedef and Packages
- M2L9 — Array Manipulation Methods

### Module 3 — SystemVerilog RTL Design (8 hours)
- M3L1 — always_comb, always_ff and always_latch
- M3L2 — Unique and Priority Statements
- M3L3 — SystemVerilog Functions and Tasks
- M3L4 — Parameterized RTL Design
- M3L5 — Interface-Based RTL Design
- M3L6 — Synthesizable SystemVerilog Constructs
- M3L7 — RTL Coding Guidelines

### Module 4 — Testbench Architecture (10 hours)
- M4L1 — SystemVerilog Testbench Structure
- M4L2 — Clock and Reset Generation
- M4L3 — Simulation Scheduling and Event Regions
- M4L4 — Race Conditions
- M4L5 — Interfaces and Modports
- M4L6 — Clocking Blocks
- M4L7 — Virtual Interfaces
- M4L8 — Program Blocks and Simulation Semantics
- M4L9 — Self-Checking Testbench

### Module 5 — Object-Oriented Programming (OOP) (10 hours)
- M5L1 — Introduction to Object-Oriented Programming
- M5L2 — Classes and Objects
- M5L3 — Properties and Methods
- M5L4 — Constructors
- M5L5 — Object Handles and Object Copying
- M5L6 — Encapsulation
- M5L7 — Inheritance
- M5L8 — Polymorphism and Virtual Methods
- M5L9 — Abstract Classes and Pure Virtual Methods
- M5L10 — Parameterized Classes

### Module 6 — Constrained Random Verification (10 hours)
- M6L1 — Introduction to Random Verification
- M6L2 — Random Variables: rand and randc
- M6L3 — Randomize Method
- M6L4 — Constraint Blocks
- M6L5 — Inline Constraints
- M6L6 — Conditional and Implication Constraints
- M6L7 — Distribution Constraints
- M6L8 — Array Randomization
- M6L9 — Constraint Inheritance and Control
- M6L10 — Random Seeds and Reproducibility

### Module 7 — Threads and Interprocess Communication (8 hours)
- M7L1 — Concurrent and Sequential Processes
- M7L2 — fork-join
- M7L3 — fork-join_any and fork-join_none
- M7L4 — Process Synchronization
- M7L5 — Events
- M7L6 — Semaphores
- M7L7 — Mailboxes
- M7L8 — Process Control and Timeout Handling

### Module 8 — Layered Testbench Design (12 hours)
- M8L1 — Transaction-Based Verification
- M8L2 — Transaction Class
- M8L3 — Generator
- M8L4 — Driver
- M8L5 — Monitor
- M8L6 — Reference Model
- M8L7 — Scoreboard
- M8L8 — Verification Environment
- M8L9 — Test Class
- M8L10 — Reusable Verification Components

The central exercise is a pure SystemVerilog layered testbench, with transactions passed from generator to driver, DUT observations collected by a monitor, and actual results compared against a reference model in the scoreboard. It prepares learners for UVM without requiring the framework.

```mermaid
flowchart LR
    T[Test] --> G[Generator]
    G --> D[Driver]
    D --> DUT[DUT]
    DUT --> M[Monitor]
    G --> R[Reference model]
    R --> S[Scoreboard]
    M --> S
```

### Module 9 — SystemVerilog Assertions (SVA) (10 hours)
- M9L1 — Introduction to Assertion-Based Verification
- M9L2 — Immediate Assertions
- M9L3 — Concurrent Assertions
- M9L4 — Sequences and Properties
- M9L5 — Overlapping and Non-Overlapping Implication
- M9L6 — Temporal Operators and Repetition
- M9L7 — Sampled Value Functions
- M9L8 — Clock and Reset in Assertions
- M9L9 — Assert, Assume and Cover
- M9L10 — Protocol Verification Using Assertions

### Module 10 — Functional Coverage (10 hours)
- M10L1 — Code Coverage and Functional Coverage
- M10L2 — Covergroups and Coverpoints
- M10L3 — Automatic and Explicit Bins
- M10L4 — Ignore Bins and Illegal Bins
- M10L5 — Transition Coverage
- M10L6 — Cross Coverage
- M10L7 — Coverage Sampling
- M10L8 — Coverage Options
- M10L9 — Coverage Report Analysis
- M10L10 — Coverage-Driven Verification and Coverage Closure

### Module 11 — Advanced Verification Techniques (12 hours)
- M11L1 — Register Verification
- M11L2 — Memory Verification
- M11L3 — FIFO Verification
- M11L4 — Interrupt Controller Verification
- M11L5 — Clock Domain Crossing Verification
- M11L6 — Bus Protocol Verification
- M11L7 — Error Injection and Corner Cases
- M11L8 — Regression Testing
- M11L9 — Simulation Automation Using Tcl and Python
- M11L10 — Introduction to Formal Verification

### Module 12 — SystemVerilog Verification Projects (20 hours)
- M12L1 — ALU Functional Verification
- M12L2 — FSM Verification
- M12L3 — Synchronous FIFO Verification
- M12L4 — Asynchronous FIFO Verification
- M12L5 — UART Controller Verification
- M12L6 — SPI Controller Verification
- M12L7 — APB Protocol Verification
- M12L8 — AXI4-Lite Protocol Verification
- M12L9 — DMA Controller Verification
- M12L10 — Final Verification Project and Technical Documentation

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. Introduction to Functional Verification | 4 h | 2 h | 6 h |
| 2. SystemVerilog Language Fundamentals | 4 h | 4 h | 8 h |
| 3. SystemVerilog RTL Design | 4 h | 4 h | 8 h |
| 4. Testbench Architecture | 4 h | 6 h | 10 h |
| 5. Object-Oriented Programming (OOP) | 4 h | 6 h | 10 h |
| 6. Constrained Random Verification | 4 h | 6 h | 10 h |
| 7. Threads and Interprocess Communication | 4 h | 4 h | 8 h |
| 8. Layered Testbench Design | 4 h | 8 h | 12 h |
| 9. SystemVerilog Assertions (SVA) | 4 h | 6 h | 10 h |
| 10. Functional Coverage | 4 h | 6 h | 10 h |
| 11. Advanced Verification Techniques | 4 h | 8 h | 12 h |
| 12. SystemVerilog Verification Projects | 2 h | 18 h | 20 h |
| **Total** | **46 h** | **78 h** | **124 h** |

## Planned practical labs

| Lab | DUT | Verification skills |
|---|---|---|
| Lab 01 | ALU | Self-checking testbench |
| Lab 02 | Counter | Assertions |
| Lab 03 | FSM | State and transition coverage |
| Lab 04 | RAM | Reference model |
| Lab 05 | Synchronous FIFO | Scoreboard, constrained random |
| Lab 06 | Asynchronous FIFO | CDC verification |
| Lab 07 | Interrupt Controller | Event and priority verification |
| Lab 08 | UART | Transaction-based verification |
| Lab 09 | SPI | Layered testbench |
| Lab 10 | APB | Protocol assertions |
| Lab 11 | AXI4-Lite | Protocol and functional coverage |
| Lab 12 | DMA | System-level verification |

Existing lab topics such as ALU coverage, CDC RAM/UART, FIFO, AXI and DMA can be reused as appropriate. For CDC exercises, functional simulation complements rather than replaces structural CDC analysis and timing review.

## Reference materials

- Chris Spear and Greg Tumbush, [SystemVerilog for Verification](SystemVerilog%20for%20Verification.pdf).
- [Existing teaching labs](../labs/).

The PDF is a third-party reference, not an authored course deliverable; permission for public redistribution should be reviewed.

## Existing classroom exercise: Functional coverage

### Can a test hit every state while missing a transition?

Open the ChipLab trace. Compare 0 → 1 → 2 with 0 → 2 → 1. Each sequence visits all three states, but only the second contains a direct 0 → 2 transition.

### Suggested exercise

Define separate bins for state values and for the six directed transitions between distinct states. Run each sequence independently, excluding reset samples. Predict the hits before opening the coverage report.

### What to submit

Submit a bin-by-bin comparison. Each isolated sequence hits three state values and two directed transitions. Explain any extra hit at a test boundary. Add a checker for illegal transitions using a separate design specification.


## Further study

1. [Verilog HDL – Digital Design and FPGA Fundamentals](../01-verilog-hdl-digital-design/) (prerequisite).
2. SystemVerilog for Functional Verification (this course).
3. Universal Verification Methodology (UVM) — planned separate course.
4. Advanced SoC Verification and FPGA Emulation — follow-on learning.

## Course status

**Syllabus drafted.** This outline describes the proposed course and laboratory sequence, not a claim that every lesson, lab or project has already been published.

[Back to teaching portfolio](../)
