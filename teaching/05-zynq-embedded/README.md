# Zynq SoC Architecture and Embedded Systems Design

[Teaching overview](../) · [Verilog HDL](../01-verilog-hdl-digital-design/) · [SystemVerilog Verification](../03-systemverilog-functional-verification/) · [Vivado Design Suite](../04-vivado-design-suite/)

## Course description

An independent, hands-on course in SoC architecture, embedded hardware/software co-design and system integration. Learners build a complete processing-system and programmable-logic platform, implement reusable AXI peripherals, develop embedded software, and verify boot, data movement and interrupt behavior on FPGA-based SoCs.

The course emphasizes Zynq-7000 and Zynq UltraScale+ MPSoC, with soft-core processor systems and a foundation for Embedded Linux and hardware acceleration.

**Target learners:** Students and engineers pursuing FPGA, SoC integration, embedded systems and FPGA prototyping.  
**Prerequisites:** Digital design, synthesizable Verilog/SystemVerilog, C programming, basic computer architecture and Vivado implementation.  
**Tools and hardware:** AMD Vivado, Vitis, EZ-ZYNQ7 (Zynq-7010/7020), Kria KV260 (Zynq UltraScale+ MPSoC), and compatible development platforms as required.  
**Suggested duration:** 176 hours (53 hours of theory and 123 hours of practical work).

## Learning outcomes

- Analyze SoC processors, accelerators, interconnect, memory hierarchy, peripherals, clock/reset and interrupt architecture.
- Partition applications across PS and PL and select appropriate interfaces based on bandwidth, latency and coherency requirements.
- Design, verify and integrate custom AXI peripherals and data paths, including interrupt and DMA support.
- Create Vivado embedded hardware platforms, export XSA, generate Vitis software platforms and BSPs, and develop standalone applications.
- Configure and debug supported boot modes and Linux application integration.
- Build soft-core processor subsystems and evaluate architectural trade-offs.
- Perform hardware/software co-debug, measure system performance and prepare reproducible integration and validation evidence.

## PS/PL integration architecture

<p align="center">
  <img src="images/zynq-ps-pl-architecture.svg" alt="Zynq SoC PS/PL integration architecture" width="650">
</p>

The diagram is conceptual. Port names, interconnect behavior and coherency mechanisms differ across device families.

## Course syllabus

### Module 1 — SoC Architecture and Hardware/Software Co-Design (6 hours)
- M1L1 — ASIC SoCs, FPGA-based SoCs and adaptive computing
- M1L2 — Processor subsystem, interconnect, memory and peripheral architecture
- M1L3 — Hardware/software partitioning and control/data planes
- M1L4 — Latency, throughput, bandwidth, power and resource budgets
- M1L5 — Memory-mapped register interfaces and system address maps
- M1L6 — Design specifications, integration plans and verification strategy

### Module 2 — Zynq-7000 Processing System Architecture (10 hours)
- M2L1 — Zynq-7000 PS and PL organization
- M2L2 — Arm Cortex-A9 application processors and execution modes
- M2L3 — NEON SIMD and floating-point processing
- M2L4 — L1/L2 caches, MMU, memory attributes and barriers
- M2L5 — On-chip memory (OCM), DDR controller and boot memory
- M2L6 — PS interconnect, address decoding and arbitration
- M2L7 — MIO, EMIO and PS-to-PL connectivity
- M2L8 — PS clock, reset and power-control architecture

### Module 3 — Zynq UltraScale+ MPSoC Architecture (10 hours)
- M3L1 — Zynq UltraScale+ processing system and programmable logic
- M3L2 — Cortex-A53 application processing unit and Cortex-R5 real-time processing unit
- M3L3 — GPU, media and peripheral blocks: device-specific capabilities
- M3L4 — Full-power and low-power domains, PMU and system management
- M3L5 — Memory hierarchy, address translation and interconnect
- M3L6 — PS–PL AXI ports, coherency and interrupt resources
- M3L7 — Heterogeneous execution, AMP and processor isolation concepts
- M3L8 — Comparing Zynq-7000, Zynq UltraScale+ and Versal architectures

### Module 4 — PS Peripherals, Clocking and Board Integration (10 hours)
- M4L1 — MIO pin multiplexing and EMIO routing
- M4L2 — GPIO, UART and timers
- M4L3 — SPI, I2C and CAN peripheral controllers
- M4L4 — SD/SDIO and standalone storage access
- M4L5 — Gigabit Ethernet, USB and external PHY integration
- M4L6 — PS and PL clocks, reset sequencing and frequency planning
- M4L7 — Board presets, pinouts, electrical constraints and configuration review
- M4L8 — Peripheral initialization and fault isolation

### Module 5 — AMBA and PS/PL Communication (12 hours)
- M5L1 — AMBA system interconnect and address map
- M5L2 — AXI4, AXI4-Lite and AXI4-Stream roles
- M5L3 — AXI independent channels and valid/ready handshakes
- M5L4 — Burst transfers, byte strobes, IDs, ordering and responses
- M5L5 — Backpressure and transaction completion
- M5L6 — Interconnect and SmartConnect topology; arbitration, width and protocol conversion
- M5L7 — Zynq-7000 GP/HP/ACP ports versus MPSoC HPM/HP/HPC ports
- M5L8 — Clock-domain crossing and reset across AXI interfaces
- M5L9 — APB bridges and memory-mapped peripheral control

### Module 6 — Interrupt Architecture and Real-Time Event Handling (10 hours)
- M6L1 — Exception and interrupt delivery from peripheral to processor
- M6L2 — Generic Interrupt Controller (GIC), IDs and priorities
- M6L3 — Fabric-to-processor interrupts and interrupt concatenation
- M6L4 — Edge/level triggering, masking, acknowledgement and clearing
- M6L5 — Interrupt service routines and deferred processing
- M6L6 — Polling versus interrupt-driven architecture
- M6L7 — Timers, periodic scheduling, interrupt latency and jitter

### Module 7 — Vivado Embedded Hardware Design and Handoff (12 hours)
- M7L1 — Creating Zynq processing-system block designs
- M7L2 — PS configuration, DDR parameters and board presets
- M7L3 — AXI GPIO, timers and peripheral integration
- M7L4 — Address Editor and memory-map validation
- M7L5 — Clock/reset connection, interrupt wiring and block-design validation
- M7L6 — Simulation boundaries and generated HDL wrappers
- M7L7 — Synthesis, implementation, bitstream and timing checks
- M7L8 — Exporting hardware as XSA and distinguishing hardware handoff from BSP generation
- M7L9 — Versioning hardware platforms and coordinating hardware/software changes

### Module 8 — Custom AXI IP Design and Functional Verification (14 hours)
- M8L1 — Writing a peripheral specification and register map
- M8L2 — AXI4-Lite slave register logic and reset defaults
- M8L3 — Read/write behavior, byte strobes and error responses
- M8L4 — Custom AXI peripheral generation and packaging
- M8L5 — AXI Verification IP and bus functional models
- M8L6 — Directed and randomized transaction verification
- M8L7 — Protocol assertions, backpressure and functional coverage
- M8L8 — Interrupt-capable peripherals and software-visible status
- M8L9 — Integration tests from RTL simulation to board-level access

### Module 9 — Memory Architecture, DMA and Data Movement (14 hours)
- M9L1 — PS DDR, OCM, PL BRAM and memory bandwidth
- M9L2 — CPU-driven transfers versus DMA
- M9L3 — PS DMA controller versus AXI DMA and AXI CDMA in PL
- M9L4 — AXI DMA MM2S/S2MM channels and stream framing
- M9L5 — Simple transfers, scatter-gather descriptors and interrupt completion
- M9L6 — AXI Stream FIFO, data packing, TLAST and TKEEP
- M9L7 — HP/HPC/ACP port selection and coherent versus non-coherent transfers
- M9L8 — DMA buffers, alignment, cache clean/invalidate and memory barriers
- M9L9 — Measuring throughput, latency and DDR contention

### Module 10 — Soft-Core Processor Systems — MicroBlaze and MicroBlaze V (10 hours)
- M10L1 — Classic MicroBlaze architecture and processor configurations
- M10L2 — Local memory, block RAM, cache and AXI peripherals
- M10L3 — MicroBlaze V: RISC-V ISA, RV32/RV64 configurations and optional extensions
- M10L4 — Classic MicroBlaze, MicroBlaze V and PicoRV32: ISA, tools, resources and software portability
- M10L5 — Vivado MicroBlaze V subsystem: BRAM, AXI peripherals, interrupts and address map
- M10L6 — Vitis RISC-V standalone application, BSP, JTAG/debug and processor bring-up
- M10L7 — MicroBlaze V privilege modes, cache and optional MMU; standalone, RTOS and Linux-capable configurations
- M10L8 — Arm PS plus MicroBlaze V in PL: heterogeneous processing, optional shared registers/mailbox and synchronization

<p align="center">
  <img src="images/zynq-microblaze-v-architecture.svg" alt="Conceptual Zynq processing system with MicroBlaze V RISC-V soft processor in programmable logic" width="650">
</p>

MicroBlaze V implements the RISC-V ISA in programmable logic; the Arm processing system remains a separate hard processor subsystem. The diagram shows a proposed standalone PL processor with local memory and AXI peripherals, plus an optional communication interface to the PS. Tool, device and configuration support must be checked before implementation. See [AMD MicroBlaze V Processor Reference Guide (UG1629)](https://docs.amd.com/r/en-US/ug1629-microblaze-v-user-guide).

### Module 11 — Vitis Embedded Software Development and BSP (10 hours)
- M11L1 — Hardware XSA, Vitis platform, software domains and applications
- M11L2 — BSP generation and device-driver configuration
- M11L3 — Standalone C/C++ toolchain, compilation and linking
- M11L4 — Linker scripts, sections, stack, heap and memory placement
- M11L5 — Memory-mapped I/O and hardware register access
- M11L6 — JTAG run and debug configuration
- M11L7 — Updating a platform and rebuilding applications after hardware changes

### Module 12 — Bare-Metal Software and Peripheral Drivers (12 hours)
- M12L1 — Standalone initialization and device-driver APIs
- M12L2 — GPIO and timer software development
- M12L3 — UART, SPI, I2C and sensor/device control
- M12L4 — Interrupt registration, ISR design and DMA completion
- M12L5 — SD card FAT filesystem access
- M12L6 — Custom device drivers and hardware abstraction layers
- M12L7 — Timeouts, errors and defensive register access
- M12L8 — Software profiling and performance counters
- M12L9 — Real-time operating system concepts and scheduling trade-offs

### Module 13 — Boot Architecture and System Bring-Up (10 hours)
- M13L1 — Zynq-7000 BootROM, FSBL and boot image concepts
- M13L2 — Zynq UltraScale+ boot chain, FSBL, PMU firmware and optional later boot stages
- M13L3 — Boot partitions, executable images and PL bitstream loading
- M13L4 — JTAG, SD and QSPI boot options; board-specific restrictions
- M13L5 — Bootloader and U-Boot fundamentals
- M13L6 — Startup clocks, DDR initialization and debug UART logs
- M13L7 — Boot image versioning, recovery and first-power-on checklist
- M13L8 — Safe development practices for nonvolatile configuration

### Module 14 — Embedded Linux Integration Fundamentals (10 hours)
- M14L1 — Bare-metal, RTOS and Linux execution models
- M14L2 — Linux boot components and device tree
- M14L3 — PetaLinux and Yocto/Buildroot overview; full build flow in the follow-on course
- M14L4 — Hardware description, memory reservations and interrupt resources
- M14L5 — Building and running a Linux user-space application
- M14L6 — Accessing custom IP through an appropriate driver or UIO where supported
- M14L7 — DMA integration, kernel/user address separation and cache ownership
- M14L8 — Basic Linux bring-up and hardware/software diagnosis

### Module 15 — System-Level Debugging, Performance and FPGA Prototyping (12 hours)
- M15L1 — Hardware/software integration and test strategy
- M15L2 — Vitis debugger, breakpoints, watchpoints and memory inspection
- M15L3 — ILA, VIO and AXI transactions at the hardware/software boundary
- M15L4 — Hardware/software cross-triggering where supported
- M15L5 — Tracing and profiling CPU, DMA, interconnect and DDR behavior
- M15L6 — Performance bottleneck analysis and power/performance trade-offs
- M15L7 — Protocol verification, CDC validation and regression tests
- M15L8 — FPGA prototyping versus multi-FPGA emulation, pre-silicon software bring-up and ASIC-to-FPGA adaptation (conceptual)
- M15L9 — Automating build and bring-up with Tcl/Python and documenting failures

### Module 16 — Integrated SoC Projects (14 hours)
- M16L1 — AXI4-Lite register-mapped GPIO/PWM subsystem
- M16L2 — Interrupt-driven UART or I2C peripheral system
- M16L3 — DDR-to-PL streaming datapath and DMA loopback
- M16L4 — MicroBlaze V RISC-V or classic MicroBlaze processor subsystem
- M16L5 — Frame-buffer/HDMI pipeline where supported
- M16L6 — Compact voice PCM/TDM data-path demonstrator (optional)
- M16L7 — SoC integration capstone, validation and technical documentation

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. SoC Architecture and Hardware/Software Co-Design | 3 h | 3 h | 6 h |
| 2. Zynq-7000 Processing System Architecture | 4 h | 6 h | 10 h |
| 3. Zynq UltraScale+ MPSoC Architecture | 4 h | 6 h | 10 h |
| 4. PS Peripherals, Clocking and Board Integration | 3 h | 7 h | 10 h |
| 5. AMBA and PS/PL Communication | 4 h | 8 h | 12 h |
| 6. Interrupt Architecture and Real-Time Event Handling | 3 h | 7 h | 10 h |
| 7. Vivado Embedded Hardware Design and Handoff | 3 h | 9 h | 12 h |
| 8. Custom AXI IP Design and Functional Verification | 4 h | 10 h | 14 h |
| 9. Memory Architecture, DMA and Data Movement | 4 h | 10 h | 14 h |
| 10. Soft-Core Processor Systems — MicroBlaze and MicroBlaze V | 3 h | 7 h | 10 h |
| 11. Vitis Embedded Software Development and BSP | 3 h | 7 h | 10 h |
| 12. Bare-Metal Software and Peripheral Drivers | 3 h | 9 h | 12 h |
| 13. Boot Architecture and System Bring-Up | 3 h | 7 h | 10 h |
| 14. Embedded Linux Integration Fundamentals | 3 h | 7 h | 10 h |
| 15. System-Level Debugging, Performance and FPGA Prototyping | 4 h | 8 h | 12 h |
| 16. Integrated SoC Projects | 2 h | 12 h | 14 h |
| **Total** | **53 h** | **123 h** | **176 h** |

## Planned practical labs

The 40 planned exercises progress from architecture analysis and platform creation to hardware/software integration, verification, boot and system-level debugging. Lab designs and deliverables are original proposals.

| Lab | Module | Exercise | Practical task |
|---|---:|---|---|
| L01 | M1 | System architecture study | Specify a control and streaming-data path for a small acquisition subsystem; choose PS/PL responsibilities. |
| L02 | M2 | Cortex-A9 processor and memory test | Run a small standalone CPU/memory program; compare OCM and DDR access using a controlled experiment. |
| L03 | M2 | Cache and SIMD study | Measure a scalar and SIMD-capable workload when available; compare cache effects and document assumptions. |
| L04 | M3 | MPSoC processing-system platform | Inspect A53/R5 domains and construct a board-compatible minimal PS/PL platform or use a supported platform image. |
| L05 | M3 | Heterogeneous processor study | Run or simulate separate A53/R5 tasks where supported; identify shared-memory and synchronization requirements. |
| L06 | M4 | PS GPIO and EMIO | Access PS GPIO and route a status signal through PL; verify board-specific pin mapping. |
| L07 | M4 | PS low-speed peripherals | Use UART and a supported SPI or I2C peripheral; observe transactions and handle timeout errors. |
| L08 | M4 | Ethernet connectivity | Run a basic network loopback or application on a compatible board with an Ethernet PHY; measure local transfer behavior. |
| L09 | M5 | AXI transactions in simulation | Use a testbench or AXI VIP to exercise read/write channels, bursts and stalls. |
| L10 | M5 | PS/PL communication paths | Compare a register control plane and a memory/stream data plane; select interfaces and explain trade-offs. |
| L11 | M6 | Interrupt delivery and GIC | Configure PL-to-PS interrupt routing and identify the interrupt source and ID. |
| L12 | M6 | Interrupt-driven timer | Create a periodic timer ISR and compare polling versus interrupt latency. |
| L13 | M7 | Zynq-7000 hardware platform | Create a minimal PS block design, AXI GPIO, clocks and reset; validate, implement and export an XSA. |
| L14 | M7 | Address and reset review | Audit address allocation, reset polarity and clock connections; resolve a controlled integration fault. |
| L15 | M8 | Custom AXI4-Lite peripheral | Create a parameterized PWM or GPIO register block and document access permissions, reset values and errors. |
| L16 | M8 | AXI bus functional verification | Verify register reads and writes, byte strobes, backpressure and ordering using VIP or an independent BFM. |
| L17 | M8 | Interrupt-capable custom IP | Add a status/interrupt register and test interrupt generation, clear and masking behavior. |
| L18 | M9 | PS DMA experiment | Perform a supported PS DMA transfer and compare CPU copies with DMA completion and timing. |
| L19 | M9 | AXI DMA stream loopback | Transfer data from DDR to a PL streaming loopback and back; check bytes, TLAST and interrupt completion. |
| L20 | M9 | DMA cache coherency | Compare correct buffer cache maintenance with a controlled stale-data test; document coherent/non-coherent assumptions. |
| L21 | M9 | Scatter-gather and throughput | Where supported, compare simple and descriptor-based DMA, transfer lengths and interrupt overhead. |
| L22 | M10 | MicroBlaze in PL | Construct a BRAM-based processor system with AXI GPIO/UART and run a standalone application. |
| L23 | M10 | MicroBlaze V RISC-V subsystem | Configure a supported MicroBlaze V core with local BRAM, AXI UART/GPIO and optional interrupt controller; build a standalone RISC-V application in Vitis, validate execution and compare timing/utilization with classic MicroBlaze. Use a documented simulation alternative if the target is unsupported. |
| L24 | M11 | Vitis platform and BSP | Import hardware XSA, select a processor/domain, generate software support and run Hello World. |
| L25 | M11 | Platform update workflow | Modify hardware address or peripheral configuration, export updated XSA and regenerate the software platform. |
| L26 | M11 | Linker and memory regions | Place selected code/data in valid memory regions and inspect ELF sections and map files. |
| L27 | M12 | Bare-metal peripheral application | Write a C application controlling a custom AXI peripheral with explicit status and timeout handling. |
| L28 | M12 | FAT filesystem access | Read/write a test data file through the supported standalone SD/FAT stack. |
| L29 | M12 | Interrupt and DMA driver integration | Implement an ISR-driven application, clear status correctly and verify data completion. |
| L30 | M12 | Custom driver abstraction | Separate register access from application logic; test normal and error cases. |
| L31 | M13 | Boot image generation | Generate a supported board boot image and verify partition composition and version consistency. |
| L32 | M13 | SD or JTAG bring-up | Boot a development image using an available safe boot mode; inspect UART output and record bring-up checkpoints. |
| L33 | M14 | Linux application build | Build and execute a small C program on a supported Linux target or emulator. |
| L34 | M14 | PetaLinux application integration | Use a supported PetaLinux environment to add a simple application; document the resulting deployment artifacts. |
| L35 | M14 | Device-tree and userspace IP access | Describe custom IP resources and use an appropriate driver or UIO to access the lab device; avoid arbitrary physical-memory access. |
| L36 | M15 | Vitis software debug | Use breakpoints, memory inspection and fault diagnosis in a small standalone application. |
| L37 | M15 | Hardware/software ILA debug | Correlate software register operations with an AXI waveform and use cross-triggering if the platform supports it. |
| L38 | M15 | System performance profiling | Measure CPU time, interrupt latency and DMA throughput; identify likely interconnect/memory bottlenecks with evidence. |
| L39 | M15 | Reproducible integration regression | Automate project rebuild and integration tests with Tcl/Python; record timing and functional results. |
| L40 | M16 | SoC capstone | Integrate processor, AXI registers, interrupt and DMA or an equivalent justified data path; submit RTL, tests, hardware and software evidence. |

## Hardware and software development flow

<p align="center">
  <img src="images/zynq-hardware-software-flow.svg" alt="Zynq hardware and software development flow" width="650">
</p>

XSA is a hardware handoff artifact, not a BSP. The software platform and domain generate or configure the appropriate software support for the target processor and execution environment.

## Hardware platforms

| Platform | Intended use |
|---|---|
| EZ-ZYNQ7 (Zynq-7000) | Core PS/PL, AXI, DMA, interrupt, Vitis and bare-metal integration. |
| Kria KV260 (Zynq UltraScale+ MPSoC) | MPSoC architecture, compatible A53/R5 software environments, supported AXI and Linux integration. |
| Other compatible Zynq/MPSoC development boards | Board-specific peripherals, boot modes, cross-triggering or interfaces not exposed on the primary boards. |
| FPGA simulation or processor emulation | AXI verification, architectural studies, soft-core experiments and unavailable hardware configurations. |

Check tool versions, IP availability, board pinout and device support before each lab. MicroBlaze V, advanced debug features, interfaces and boot options are device- and tool-dependent. Use simulation or documented conceptual exercises where hardware features are not available. Detailed Linux image construction, Yocto and acceleration are reserved for the follow-on curriculum.

## Project directions

- **Register-mapped peripheral controller:** GPIO, PWM, UART, SPI or I2C with AXI control and interrupt-driven C software.
- **Streaming data acquisition:** PL FIFO and AXI DMA with DDR buffers, correctness tests and measured throughput.
- **RISC-V embedded system on Zynq-7000 (planned):** Implement MicroBlaze V in the PL of a supported EZ-ZYNQ7 configuration with BRAM, AXI UART/GPIO, timer and standalone RISC-V firmware. Extend with PS/PL mailbox communication where feasible; compare resource utilization, execution and debugging with classic MicroBlaze. Linux bring-up is an optional advanced extension requiring an appropriate MMU configuration, memory and supported software stack.
- **Image/display pipeline:** Frame-buffer and HDMI output using a compatible board, with optional DMA/VDMA.
- **Voice data-path integration:** Optional PCM/TDM buffering, SPI control and DDR data movement demonstrator inspired by modular embedded PBX architecture; not a claim of a completed Zynq PBX product.

## Final project deliverables

- Architecture diagram, PS/PL partition and interface specifications.
- Register map, address map, clocks, resets, interrupts and data-flow description.
- RTL, functional testbench and AXI verification results.
- Vivado block design, XDC, timing/utilization reports and XSA.
- Vitis software platform/BSP configuration, application source and executable or supported Linux integration artifacts.
- Boot or JTAG bring-up procedure; hardware validation, ILA captures and performance measurements where applicable.
- Reproducible build scripts, error-handling tests and technical report.

## Course status

**Syllabus drafted.** The 16 modules, 40 planned labs and project directions form a proposed curriculum. Practical materials will be implemented and validated progressively. This independent course uses Vivado and Vitis as engineering tools; it does not imply vendor endorsement or certification.

[Back to teaching portfolio](../)
