# Embedded Linux and FPGA Hardware Acceleration

[Teaching overview](../) · [Vivado Design Suite](../04-vivado-design-suite/) · [Zynq SoC Architecture and Embedded Systems Design](../05-zynq-embedded/)

## Course description

An independent, hands-on course in embedded Linux, hardware/software integration and FPGA-based application acceleration. Learners build and customize Linux images, integrate programmable-logic peripherals with the Linux software stack, develop accelerators in C/C++ or RTL, and measure the performance of complete applications.

The course extends the Zynq SoC curriculum from standalone software and AXI integration to production-oriented Linux development, accelerator design, runtime integration and reproducible system validation.

**Target learners:** Students and engineers pursuing embedded Linux, FPGA acceleration, SoC integration and heterogeneous computing.  
**Prerequisites:** C/C++ programming, Linux command line, digital design, Verilog/SystemVerilog, AXI, Vivado and basic Zynq hardware/software integration.  
**Tools and hardware:** Linux, Git, cross-compilers, GDB, Yocto Project/BitBake, Buildroot, PetaLinux where appropriate, Vivado, Vitis HLS, Vitis acceleration tools, XRT and compatible FPGA platforms.  
**Suggested duration:** 174 hours (54 hours of theory and 120 hours of practical work).

## Learning outcomes

- Build, customize, deploy and debug embedded Linux images and cross-compiled applications.
- Develop board support, device-tree descriptions and Linux interfaces for custom FPGA peripherals.
- Design interrupt-driven Linux drivers and integrate DMA with correct buffer ownership and synchronization.
- Identify suitable compute workloads and develop HLS accelerators with verified numerical behavior and hardware interfaces.
- Optimize latency, initiation interval, throughput, memory access and FPGA resource utilization.
- Integrate accelerators as Vivado IP or compatible Vitis compute kernels, selecting the software stack appropriate to the target.
- Develop runtime-controlled applications, profile end-to-end performance and compare results with a CPU reference.
- Deliver reproducible hardware/software builds, integration tests and technical performance reports.

## Linux and FPGA acceleration architecture

<p align="center">
  <img src="images/linux-fpga-architecture.svg" alt="Embedded Linux and FPGA accelerator integration architecture" width="650">
</p>

The diagram distinguishes Linux control and buffer management from the PL data path. The XRT-based acceleration flow and a custom Linux driver/AXI DMA flow are alternative integration approaches; platform support determines which is appropriate.

## Course syllabus

### Module 1 — Embedded Linux and Hardware Acceleration Architecture (6 hours)
- M1L1 — Linux execution model, user space and kernel space
- M1L2 — PS/PL partitioning and workload characterization
- M1L3 — Boot, kernel, root filesystem and application relationships
- M1L4 — CPU versus FPGA execution: latency, throughput and transfer overhead
- M1L5 — Platform selection and hardware/software interface contracts

### Module 2 — Linux Boot and Board Bring-Up (10 hours)
- M2L1 — Zynq and MPSoC boot chains; board-specific firmware and bootloader roles
- M2L2 — U-Boot environment and boot sources; removable-media recovery
- M2L3 — Kernel configuration, kernel image, DTB and root filesystem
- M2L4 — Kernel command line, serial console and early boot diagnostics
- M2L5 — Filesystem mounts, init systems and system services
- M2L6 — Boot log analysis, network setup and board acceptance checks

### Module 3 — Embedded Linux Application Development (10 hours)
- M3L1 — Cross-toolchains, target architecture, ABI and sysroots
- M3L2 — C/C++ build systems, dynamic linking and shared libraries
- M3L3 — Processes, threads, signals, synchronization and IPC
- M3L4 — File descriptors, poll/select and system-call error handling
- M3L5 — Buildroot overview and lightweight root filesystem construction
- M3L6 — Remote deployment, GDB and application debugging

### Module 4 — Yocto Project and Reproducible Linux Images (12 hours)
- M4L1 — OpenEmbedded, BitBake, Poky and build directory organization
- M4L2 — Layers, recipes, classes, tasks and package dependencies
- M4L3 — Machine, distro and image configuration; layer compatibility
- M4L4 — Writing recipes for source code, patches, licenses and install tasks
- M4L5 — Adding packages, services and configuration to a custom image
- M4L6 — SDK generation, sysroots and application cross-compilation
- M4L7 — Shared state, downloads, build logs and reproducibility

### Module 5 — Board Support, Device Tree and Linux Distribution Integration (12 hours)
- M5L1 — BSP layers, hardware handoff and machine configuration
- M5L2 — PetaLinux as a platform-specific Linux build workflow
- M5L3 — Device tree syntax, bindings, compatible strings and phandles
- M5L4 — Memory ranges, clocks, resets, interrupts and reserved memory
- M5L5 — Integrating custom PL peripherals and supported overlays
- M5L6 — Kernel configuration fragments, driver inclusion and device-tree changes
- M5L7 — Image packaging, deployment and version-controlled board support

### Module 6 — Linux Device Drivers and Register-Mapped IP (12 hours)
- M6L1 — Linux device model, platform devices and driver binding
- M6L2 — Kernel modules, probe/remove and resource lifecycle
- M6L3 — MMIO resource mapping, read/write access and ordering
- M6L4 — Character devices, file operations and ioctl interface design
- M6L5 — Interrupt handling, wait queues, polling and deferred work
- M6L6 — UIO versus kernel drivers: ownership, security and use cases
- M6L7 — Driver debugging, kernel logs and error recovery

### Module 7 — DMA, Shared Memory and Streaming Data (12 hours)
- M7L1 — Virtual, physical and device DMA addresses; addressability constraints
- M7L2 — DMA mapping API, coherent allocations and streaming mappings
- M7L3 — Cache ownership, synchronization, alignment and memory barriers
- M7L4 — AXI DMA, DMAengine, scatter-gather and completion callbacks
- M7L5 — AXI4-Stream framing, backpressure, buffering and throughput
- M7L6 — Safe kernel/user buffer exchange and supported sharing mechanisms
- M7L7 — Transfer timeouts, error handling and data integrity tests

### Module 8 — Acceleration Architecture and CPU Baseline (8 hours)
- M8L1 — Workload profiling and acceleration candidate selection
- M8L2 — Data-level parallelism, pipelining and data reuse
- M8L3 — Control plane, data plane and host/kernel communication
- M8L4 — Compute versus memory bottlenecks and arithmetic intensity
- M8L5 — End-to-end speedup, Amdahl's law and offload break-even

### Module 9 — High-Level Synthesis: C/C++ to RTL (10 hours)
- M9L1 — Synthesizable C/C++ and hardware execution semantics
- M9L2 — Vitis HLS project/component flow and target clock
- M9L3 — Golden reference models, fixed-width integer and fixed-point types
- M9L4 — C simulation, synthesis reports and RTL co-simulation
- M9L5 — Latency, initiation interval and throughput interpretation
- M9L6 — Function hierarchy, loops and unsupported dynamic constructs

### Module 10 — HLS Optimization and Memory Architecture (12 hours)
- M10L1 — Loop pipelining, unrolling and trip-count analysis
- M10L2 — Loop dependencies, scheduling constraints and achievable II
- M10L3 — Array partitioning, reshaping, banking and memory port limits
- M10L4 — Resource sharing, operator binding, DSP and BRAM usage
- M10L5 — Fixed-point precision, rounding, saturation and numerical error
- M10L6 — Tiling, burst access and data reuse
- M10L7 — Exploring latency, timing, area and throughput trade-offs

### Module 11 — HLS Interfaces and Streaming Dataflow (12 hours)
- M11L1 — AXI4-Lite control and memory-mapped AXI master interfaces
- M11L2 — AXI4-Stream data types, sideband signals and packet boundaries
- M11L3 — Block control protocols and software-visible status
- M11L4 — DATAFLOW regions, FIFOs and producer/consumer scheduling
- M11L5 — FIFO sizing, backpressure and potential deadlock
- M11L6 — Multiple compute stages, buffering and rate matching
- M11L7 — Memory-interface bundles, alignment and burst efficiency

### Module 12 — HLS IP Integration and Hardware Verification (10 hours)
- M12L1 — Export HLS design as reusable Vivado IP
- M12L2 — IP integration with PS, interconnect and DMA
- M12L3 — Register map, clocks, resets and interrupt connections
- M12L4 — C/RTL equivalence testing within the co-simulation scope
- M12L5 — AXI-level testbench, corner cases and protocol checking
- M12L6 — Implementation timing, utilization and hardware validation

### Module 13 — Vitis Application Acceleration and Platform Integration (12 hours)
- M13L1 — Acceleration platform, extensible hardware platform and software stack
- M13L2 — Host application, compute kernels and accelerator binary
- M13L3 — Creating HLS kernels and packaging compatible RTL kernels
- M13L4 — Kernel compilation, system linking and connectivity configuration
- M13L5 — Compute-unit replication, memory-bank allocation and clock selection
- M13L6 — Software emulation, hardware emulation and physical execution where supported
- M13L7 — Embedded packaging, deployment and platform/runtime compatibility

### Module 14 — XRT Host Application and Runtime Management (12 hours)
- M14L1 — Device discovery, kernel loading and compute-unit selection
- M14L2 — Buffer allocation, mapping, synchronization and transfer direction
- M14L3 — Kernel arguments, execution handles and completion timeouts
- M14L4 — Host-side scheduling, asynchronous execution and overlapping transfers
- M14L5 — Native XRT APIs and legacy OpenCL concepts where supported
- M14L6 — Error propagation, resource lifetime and runtime diagnostics
- M14L7 — Embedded runtime versus discrete-card deployment differences

### Module 15 — Performance Profiling, Validation and Release (10 hours)
- M15L1 — CPU-only reference and matched numerical comparisons
- M15L2 — Separate host overhead, buffer transfer, kernel and end-to-end timing
- M15L3 — Latency distribution, throughput, bandwidth and resource utilization
- M15L4 — Profiling timeline, memory stalls and bottleneck diagnosis
- M15L5 — Regression tests, boundary cases and long-running stability tests
- M15L6 — Instrumented hardware debugging and reproducible experiments
- M15L7 — Versioned software, hardware and benchmark release artifacts

### Module 16 — Integrated Linux and FPGA Acceleration Projects (14 hours)
- M16L1 — Define workload, data formats, interfaces and measurable targets
- M16L2 — Build or configure target Linux and deploy the application
- M16L3 — Integrate an RTL or HLS accelerator with an appropriate software interface
- M16L4 — Verify correctness against CPU reference and debug failure cases
- M16L5 — Evaluate performance and trade-offs using reproducible measurements
- M16L6 — Document architecture, implementation and release evidence

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. Embedded Linux and Hardware Acceleration Architecture | 2 h | 4 h | 6 h |
| 2. Linux Boot and Board Bring-Up | 3 h | 7 h | 10 h |
| 3. Embedded Linux Application Development | 3 h | 7 h | 10 h |
| 4. Yocto Project and Reproducible Linux Images | 4 h | 8 h | 12 h |
| 5. Board Support, Device Tree and Linux Distribution Integration | 4 h | 8 h | 12 h |
| 6. Linux Device Drivers and Register-Mapped IP | 4 h | 8 h | 12 h |
| 7. DMA, Shared Memory and Streaming Data | 4 h | 8 h | 12 h |
| 8. Acceleration Architecture and CPU Baseline | 3 h | 5 h | 8 h |
| 9. High-Level Synthesis: C/C++ to RTL | 3 h | 7 h | 10 h |
| 10. HLS Optimization and Memory Architecture | 4 h | 8 h | 12 h |
| 11. HLS Interfaces and Streaming Dataflow | 4 h | 8 h | 12 h |
| 12. HLS IP Integration and Hardware Verification | 3 h | 7 h | 10 h |
| 13. Vitis Application Acceleration and Platform Integration | 4 h | 8 h | 12 h |
| 14. XRT Host Application and Runtime Management | 4 h | 8 h | 12 h |
| 15. Performance Profiling, Validation and Release | 3 h | 7 h | 10 h |
| 16. Integrated Linux and FPGA Acceleration Projects | 2 h | 12 h | 14 h |
| **Total** | **54 h** | **120 h** | **174 h** |

## Planned practical labs

The 42 planned exercises progress from Linux platform development to driver integration, HLS optimization, runtime-controlled acceleration and end-to-end validation. Each exercise is an independently designed proposal.

| Lab | Module | Exercise | Practical task |
|---|---:|---|---|
| L01 | M1 | Architecture and offload study | Specify a Linux-controlled streaming workload; identify control/data paths and expected bottlenecks. |
| L02 | M2 | Linux SD boot | Boot a supported board image from removable media and record boot stages and serial logs. |
| L03 | M2 | Boot fault diagnosis | Use a disposable image or simulation to diagnose an incorrect kernel argument or missing root filesystem. |
| L04 | M2 | Target bring-up checklist | Validate storage, network, system logs and basic peripherals on the target. |
| L05 | M3 | Cross-compile and debug | Build a C application against a target sysroot; deploy and debug it remotely. |
| L06 | M3 | Minimal root filesystem | Build or configure a small Buildroot image for a supported target or QEMU and run a service. |
| L07 | M4 | BitBake image build | Build a supported image and inspect layer, task and package metadata. |
| L08 | M4 | Custom Yocto layer and recipe | Package a C utility and associated configuration into a custom image. |
| L09 | M4 | Yocto SDK and reproducibility | Generate an SDK, cross-build the utility and record layer revisions and build settings. |
| L10 | M5 | Device-tree peripheral description | Describe a custom AXI register peripheral and check its address and interrupt resources. |
| L11 | M5 | BSP customization | Apply a kernel configuration fragment and board-specific device-tree patch using an appropriate build flow. |
| L12 | M5 | Hardware handoff and image deployment | Deploy matching hardware and Linux artifacts to supported removable media; check device enumeration. |
| L13 | M6 | UIO register access | Control a simple AXI peripheral via an appropriately configured UIO device; validate register behavior. |
| L14 | M6 | Platform driver | Write a small platform driver using managed MMIO resources and test probe/remove. |
| L15 | M6 | Interrupt-driven character device | Expose an interrupt event to a user application through a blocking or pollable interface. |
| L16 | M7 | Linux DMA loopback | Use a supported DMAengine client or dedicated driver to move framed data and compare buffers. |
| L17 | M7 | DMA buffer ownership | Exercise buffer mapping/synchronization and verify data integrity across repeated transfers. |
| L18 | M7 | Streaming robustness | Test varying packet lengths, backpressure, timeout and recovery behavior using simulation or hardware. |
| L19 | M8 | CPU reference benchmark | Implement and profile a vector or image operation; establish a correctness and timing baseline. |
| L20 | M8 | Offload break-even analysis | Estimate data transfer and kernel cost across input sizes; identify where acceleration may help. |
| L21 | M9 | First HLS component | Implement a vector operation with a C testbench; run synthesis and inspect reports. |
| L22 | M9 | Fixed-point arithmetic | Compare integer/fixed-point results with a floating-point reference and quantify error. |
| L23 | M9 | RTL co-simulation | Exercise corner cases and compare output with the C reference in RTL co-simulation. |
| L24 | M10 | Pipeline and unroll experiment | Compare loop II, latency and resource usage across configurations. |
| L25 | M10 | Memory banking experiment | Resolve a memory-port bottleneck using array partitioning or reshaping. |
| L26 | M10 | FIR optimization | Implement a small FIR filter and compare precision, DSP usage, throughput and timing trade-offs. |
| L27 | M11 | AXI interface design | Implement memory-mapped control and data ports; verify address and burst assumptions. |
| L28 | M11 | AXI streaming kernel | Implement packet-aware stream processing and verify sideband behavior under backpressure. |
| L29 | M11 | Multi-stage dataflow | Connect processing stages with FIFOs; analyze throughput, stalls and potential deadlock. |
| L30 | M12 | HLS IP in Vivado | Package and integrate an HLS IP with a Zynq PS and test the resulting address map. |
| L31 | M12 | Hardware validation | Run a supported hardware test and inspect ILA, timing and utilization results. |
| L32 | M13 | Acceleration platform inspection | Inspect a supported acceleration platform, available memory interfaces, clocks and runtime requirements. |
| L33 | M13 | Compile and link kernels | Build a C/C++ HLS kernel and, where supported, link an additional RTL kernel; document connectivity. |
| L34 | M13 | Emulation and packaging | Use supported software/hardware emulation modes, then prepare deployment artifacts for a compatible platform. |
| L35 | M14 | XRT host and buffers | Write a host application that manages buffers, sets kernel arguments and checks results. |
| L36 | M14 | Concurrent requests | Compare serial and overlapped host/kernel operations with appropriate synchronization. |
| L37 | M14 | Runtime fault handling | Test invalid inputs and controlled timeout/error paths; verify clean resource release. |
| L38 | M15 | End-to-end profiling | Measure CPU baseline, transfer/setup overhead, accelerator execution and total wall-clock time. |
| L39 | M15 | Performance tuning | Compare alternative data sizes, compute units or memory connectivity on a supported platform. |
| L40 | M15 | Regression and stability | Run deterministic correctness tests, repeated transfers and long-running checks; retain logs. |
| L41 | M16 | Integrated Linux accelerator project | Integrate a custom accelerator and software stack; report measured functional and performance results. |
| L42 | M16 | Reproducible release | Deliver build configuration, version manifest, test scripts, results and a documented deployment procedure. |

## Hardware/software acceleration development flow

<p align="center">
  <img src="images/linux-acceleration-flow.svg" alt="Linux platform, FPGA accelerator and system validation development flow" width="650">
</p>

Two implementation paths are considered: a Linux driver controlling Vivado-integrated IP, and a compatible Vitis/XRT platform running packaged compute kernels. Both require matched hardware and software artifacts, correctness checks and end-to-end performance measurement.

## Hardware platforms

| Platform | Intended use |
|---|---|
| EZ-ZYNQ7 (Zynq-7010/7020) | Linux boot, cross-compilation, device tree, custom AXI IP, register access, DMA and HLS-to-Vivado IP integration, subject to available board support and resources. |
| Kria KV260 (Zynq UltraScale+ MPSoC) | Supported Linux environments, embedded acceleration, runtime integration and preparation for video/edge-AI applications. |
| Compatible Vitis acceleration platform | Compute-kernel compilation/linking, supported XRT runtime, emulation and multi-compute-unit experiments. |
| Linux host and QEMU or RTL simulation | Linux software experiments, image testing and functional validation when a target feature or board is unavailable. |

Select the board, device, toolchain, acceleration platform and Linux/runtime versions together before each lab. Do not assume all Vitis/XRT features are available on Zynq-7000 or every Kria image. HLS IP can be integrated manually using Vivado without requiring an XRT platform. QEMU and tool emulation do not replace board-level timing or physical performance measurements.

## Project directions

- **Custom Linux board image:** Build a reproducible lightweight Linux image, package a C application and configure a boot-time service.
- **Linux-controlled FPGA peripheral:** Integrate a register-mapped GPIO, PWM or acquisition peripheral with device tree, driver, interrupts and a user-space application.
- **DMA streaming accelerator:** Implement a framed filter or transform using RTL or HLS; integrate DMA and validate data integrity under varying transfers.
- **DSP acceleration:** Evaluate FIR or fixed-point numerical processing against a CPU reference; report accuracy, resource usage and total execution time.
- **Image-processing acceleration:** Implement a grayscale transform, threshold or convolution; compare CPU and FPGA results and prepare for the follow-on Video and Edge AI curriculum.
- **Runtime-managed accelerator:** Use a supported Vitis/XRT platform for a vector or image kernel; evaluate buffering, concurrency and end-to-end performance.

## Final project deliverables

- System architecture, hardware/software partitioning, interface and data-format specifications.
- Linux build configuration, BSP/device-tree changes, application and driver source where applicable.
- Accelerator C/C++ or RTL source, reference model, simulation tests and functional results.
- Synthesis and implementation reports, platform or IP configuration, compatible deployment artifacts.
- CPU reference results, accelerator correctness checks, resource utilization and measured latency/throughput.
- Reproducible build and test scripts, version manifest, deployment instructions and technical report.

## Technical references

- [Yocto Project documentation](https://docs.yoctoproject.org/)
- [Linux kernel documentation](https://docs.kernel.org/)
- [Buildroot documentation](https://buildroot.org/docs.html)
- [AMD technical documentation](https://docs.amd.com/) — Vivado, Vitis HLS, PetaLinux and acceleration development guides.
- [XRT documentation](https://xilinx.github.io/XRT/)

## Course status

**Syllabus drafted.** The 16 modules, 42 planned labs and project directions form a proposed curriculum. Practical materials will be implemented and validated progressively.

[Back to teaching portfolio](../)
