# SoC Architecture and Integration

A system-level engineering reference for the design, integration and FPGA-based validation of heterogeneous systems-on-chip (SoCs). It describes a conceptual platform, not the implementation of a particular commercial chip.

## Contents

1. [CPU and SMP](#1-cpu-and-smp)
2. [GPU and DSP](#2-gpu-and-dsp)
3. [AI accelerator](#3-ai-accelerator)
4. [Interconnect and NoC](#4-interconnect-and-noc)
5. [DDR and memory subsystem](#5-ddr-and-memory-subsystem)
6. [DMA and PCIe](#6-dma-and-pcie)
7. [AXI-to-APB bridge and peripherals](#7-axi-to-apb-bridge-and-peripherals)
8. [Clock and reset management](#8-clock-and-reset-management)
9. [Interrupt controller](#9-interrupt-controller)
10. [Power management](#10-power-management)
11. [Memory map, MMU and SMMU](#11-memory-map-mmu-and-smmu)
12. [System integration example](#system-integration-example)
13. [FPGA emulation and verification plan](verification.md)
14. [Portfolio connections](#portfolio-connections)
15. [Technical references](references.md)

## System overview

An SoC combines processing engines, memory, communication interfaces and system management. The architecture must define both the data plane (instruction, data and streaming transactions) and control plane (registers, interrupts, clocks, reset and power). Not every SoC implements every block below.

```mermaid
flowchart TB
    subgraph COMPUTE["Compute subsystem"]
      CPU["CPU cores / SMP"]
      CACHE["Caches / CPU MMU"]
      CPU <--> CACHE
      GPU["GPU / DSP"]
      AI["NPU / AI accelerator"]
    end
    CACHE <--> FAB["System interconnect / NoC"]
    GPU <--> FAB
    AI <--> FAB
    FAB <--> DDR["DDR controller"]
    DDR <--> PHY["DDR PHY"]
    PHY <--> MEM["External DRAM"]
    FAB <--> RAM["On-chip SRAM / boot ROM"]
    FAB <--> SMMU["SMMU / IOMMU (optional)"]
    SMMU <--> DMA["DMA engine"]
    DMA <--> STREAM["Streaming peripheral"]
    SMMU <--> PCI["PCIe controller"]
    PCI <--> EXT["External PCIe device"]
    FAB <--> APB["AXI-to-APB bridge"]
    APB <--> IO["UART / SPI / I2C / GPIO / timer"]
    FAB <--> CTRL["System control registers"]
    IO -. IRQ .-> GIC["Interrupt controller / GIC"]
    DMA -. IRQ .-> GIC
    AI -. IRQ .-> GIC
    GIC -. IRQ .-> CPU
    CTRL -.-> CM["Clock and reset management"]
    CTRL -.-> PM["Power management"]
    PM -.-> CM
```

**Figure 1.** Conceptual logical topology. Solid links denote data or register traffic; dotted lines indicate control or interrupt relationships. Clock/reset and power control also reach other subsystems (omitted for clarity). The SMMU path depicts selected device-initiated memory transactions, not a mandatory topology for register access or every DMA-capable IP. Coherent/non-coherent interfaces and access directions depend on the platform.

For a concrete FPGA SoC example, consult AMD's Zynq 7000 TRM [R1](references.md#r1). Zynq 7000 uses AXI-based PS interconnects; the programmable NoC in Versal is a different architecture [R5](references.md#r5).

## 1. CPU and SMP

**Function.** The CPU executes firmware, operating systems and control-plane software. Symmetric multiprocessing (SMP) enables multiple cores to share an operating system and coherent memory. A processor subsystem may include private L1 caches, shared or private higher-level caches, MMUs, debug interfaces and timers.

**Design considerations.**

- Define reset vectors, boot addresses, exception handling, cache line size, memory attributes and core release sequences.
- Maintain cache coherence across participating agents. Coherence governs visibility of a cache line; memory consistency governs allowed ordering across accesses. Atomics and barriers are still required for synchronization.
- Determine whether peripheral and DMA transactions are coherent; software must manage non-coherent buffers explicitly.
- Budget compute throughput, memory latency and interrupt response separately.

**FPGA emulation.** Integrate synthesizable processor RTL, boot ROM and compatible memory interfaces when CPU behavior is in scope. A hard CPU or instruction-set simulator may substitute for it when only peripheral/software integration is required, but cannot validate the original CPU RTL.

**Verification.** Boot from reset, exercise exceptions, atomic operations, cache enable/disable, multi-core shared-memory traffic and interrupt delivery. Compare architectural state against a reference model where available.

**References:** [R1](references.md#r1), [R2](references.md#r2), [R17](references.md#r17).

## 2. GPU and DSP

**Function.** A GPU exploits parallel execution for graphics and compute workloads. A DSP specializes in signal processing using operations such as multiply-accumulate (MAC), vector/SIMD processing and predictable sample movement.

**Design considerations.**

- Select numerical precision, saturation/rounding behavior, throughput, local SRAM and shared-memory requirements.
- Separate command/control paths from high-bandwidth data transfers; define buffer ownership and completion signaling.
- For real-time DSP, account for frame timing, buffering, worst-case execution latency and underrun/overrun.

**FPGA emulation.** Map supported computation to FPGA DSP slices, LUTs and memory; preserve the programming interface, data format and completion semantics. A behavioral accelerator model can support software bring-up if the original datapath does not fit; this does not validate its arithmetic RTL.

**Verification.** Compare output against a software golden model using boundary-value vectors, overflow/rounding cases, frame synchronization and stress under memory contention.

**References:** [R3](references.md#r3), [R4](references.md#r4). The Blackfin case study is a relevant embedded DSP example, not evidence of GPU implementation.

## 3. AI accelerator

**Function.** A neural processing unit (NPU) or deep-learning processor accelerates tensor operations such as convolution and matrix multiply. A common architecture has a MAC array, local storage, scheduling logic and memory interfaces.

```mermaid
flowchart LR
    CPU["CPU / runtime"] -->|"Commands / registers"| CTRL["Scheduler"]
    CTRL --> MAC["MAC / vector engines"]
    DDR["Shared DDR"] <-->|"DMA"| BUF["Tensor SRAM / buffers"]
    BUF <--> MAC
    MAC -. Completion .-> CPU
```

**Design considerations.** Balance computational capacity and memory bandwidth; select INT8/FP16 or other supported formats, accumulation precision, tensor layout, tiling and buffer reuse. Quantization requires numerical validation, not just hardware throughput measurement.

**FPGA emulation.** Preserve command queues, address generation, interrupt signaling and data format. Map memories and arithmetic to FPGA resources, scale clocks as needed, or use a documented functional substitute for portions outside the verification scope.

**Verification.** Compare layer results to a golden model with defined numeric tolerance; test boundary dimensions, unsupported commands, DMA errors, invalid addresses and concurrent jobs.

**References:** [R6](references.md#r6), [R7](references.md#r7). The KV260 Edge AI case study provides a portfolio connection for accelerator/embedded Linux integration.

## 4. Interconnect and NoC

**Function.** An interconnect carries transactions from initiators to memory and peripheral targets. A crossbar or switched fabric offers configurable connectivity; a network-on-chip (NoC) can distribute traffic through routers and links. AXI is a transaction protocol, not a NoC topology.

| Protocol | Typical role |
| --- | --- |
| AXI4 | Memory-mapped, high-throughput read/write transactions |
| AXI4-Lite | Single-beat register/control accesses |
| AXI4-Stream | Unidirectional streaming interface; no memory address channel |
| APB | Low-complexity register access |
| AHB | Pipelined system bus, common in embedded systems |
| ACE | Coherent AXI extensions |
| CHI | Scalable coherent system interconnect protocol |

AXI memory-mapped traffic uses independent read-address (AR), read-data (R), write-address (AW), write-data (W) and write-response (B) channels. Each transfers on VALID and READY asserted together at a sampling edge. Channel independence does not remove ordering and dependency rules.

**Design considerations.** Create a non-overlapping address map; define arbitration, ordering by transaction ID, outstanding limits, backpressure and response errors. Analyze congestion, QoS, fairness, route dependencies and deadlock. Include clock/width converters where needed. Peak link bandwidth is data-width in bytes × transfer rate; actual throughput depends on protocol overhead and contention.

**FPGA emulation.** Prefer partition boundaries with manageable interface widths and traffic rates. Use protocol-aware bridges or time multiplexing with explicit buffering and reconstructed ordering. Account for added latency and inter-FPGA pin/link bandwidth; test forward and reverse paths independently.

**Verification.** Randomize READY/VALID delays, burst lengths, IDs and simultaneous initiators. Assert handshake stability, ordering and response accounting. Use address/data scoreboards and sustained traffic tests; distinguish timeout symptoms from deadlock.

**References:** [R2](references.md#r2), [R5](references.md#r5).

## 5. DDR and memory subsystem

**Function.** The memory subsystem includes on-chip ROM/SRAM and external DRAM. A DDR controller schedules requests, manages bank/row state and refresh; the PHY implements the interface timing and signaling.

```mermaid
flowchart LR
    FAB["AXI / NoC"] <--> MC["Controller: queues / scheduler / ECC"]
    MC <--> PHY["PHY: training and timing"]
    PHY <--> DDR["DRAM: ranks / banks / rows"]
```

**Design considerations.** Define capacity, address mapping, burst lengths, refresh and read/write turnaround, arbitration, ECC handling and training sequence. Theoretical DDR bandwidth is transfers per second × data bus width / 8; useful bandwidth is workload-dependent. Boot must not access DDR before the platform indicates readiness.

**FPGA emulation.** Replace unsupported ASIC PHYs with FPGA memory IP, SRAM or a transactor as appropriate. Preserve memory-visible address, ordering, error and initialization semantics where required. Record any excluded features: for example, a simplified RAM model cannot validate DDR training or refresh timing.

**Verification.** Test walking patterns, boundary addresses, concurrent read/write, burst alignment, contention and initialization failures. Inject ECC faults if modeled and verify error reporting. Measure bandwidth with documented workload and clock frequencies.

**References:** [R1](references.md#r1), [R5](references.md#r5), [R8](references.md#r8).

## 6. DMA and PCIe

**Function.** Direct memory access (DMA) moves data without the CPU copying each word. PCI Express (PCIe) is a packet-based serial interconnect supporting root complexes and endpoints. A PCIe endpoint may contain a DMA engine, but the two functions are distinct.

```mermaid
sequenceDiagram
    participant CPU
    participant D as DMA
    participant M as Memory
    participant P as Peripheral
    CPU->>M: Prepare buffer / descriptors
    CPU->>D: Publish descriptor and start
    D->>M: Fetch descriptor
    P->>D: Stream input
    D->>M: Write payload / completion
    D-->>CPU: Completion interrupt
    CPU->>M: Synchronize ownership and consume
```

**Design considerations.**

- DMA: choose simple or scatter-gather mode; specify descriptors, buffer alignment, length, circular queue ownership, completion/error IRQs and backpressure.
- Cache coherence: use the operating system DMA API and correct direction/ownership transitions. Coherent allocations still require ordering barriers where applicable; streaming mappings need synchronization when ownership changes.
- PCIe: define root complex/endpoint roles, BAR mapping, enumeration, transaction layer packets, LTSSM link state and MSI/MSI-X interrupts.

**FPGA emulation.** A PCIe hard block or host transactor can replace the ASIC PHY/controller interface outside the target scope. Document whether link training, packet protocol or only memory-mapped application behavior is exercised. Preserve DMA descriptor and interrupt semantics.

**Verification.** Validate transfer sizes, alignments, ring wrap, short packets, error responses and data integrity under stalls; verify no descriptors are completed twice. For PCIe, check enumeration, BAR accesses, interrupts, completions and error recovery as supported.

**References:** [R9](references.md#r9), [R10](references.md#r10), [R11](references.md#r11).

## 7. AXI-to-APB bridge and peripherals

**Function.** A bridge converts memory-mapped AXI accesses into simpler peripheral register cycles. For example, AMD PG073 implements AXI4-Lite to APB. An APB transfer has a setup phase followed by an access phase; completion occurs when PSEL, PENABLE and PREADY are asserted together.

| Peripheral | Interface and integration checks |
| --- | --- |
| UART | Baud-rate divisor, start/stop bits, FIFO, framing errors |
| SPI | CPOL/CPHA, chip select, bit order, frame width |
| I2C | START/STOP, ACK/NACK, open-drain signaling, clock stretching/arbitration if supported |
| GPIO | Direction, software-visible state, synchronized inputs, edge/level interrupts |
| Timer/watchdog | Reload, compare, overflow, IRQ and reset behavior |

**Design considerations.** Specify register reset values, byte strobes, reserved fields, read/write side effects, access permissions, timeout policy and PSLVERR mapping. Handle clock-domain differences with an explicit bridge rather than relying on asynchronous register buses.

**FPGA emulation.** Use synthesizable digital peripheral logic with external boards or behavioral device models. Physical characteristics such as analog voltage, pad timing and electrical bus compliance may require board or silicon testing.

**Verification.** Exercise setup/access transitions, PREADY stalls, error responses, unsupported addresses, read/write side effects and simultaneous interrupts. Run peripheral loopback and driver smoke tests.

**References:** [R1](references.md#r1), [R2](references.md#r2), [R12](references.md#r12).

## 8. Clock and reset management

**Function.** A clock subsystem distributes reference-derived clocks with PLLs, dividers and gating; a reset subsystem establishes deterministic state and sequences dependent domains.

```mermaid
flowchart TB
    REF["Reference clock"] --> PLL["PLL / clock control"]
    PLL --> A["Domain A"]
    PLL --> B["Domain B"]
    A --> CDC["CDC FIFO / handshake"]
    CDC --> B
    R["Reset controller"] --> RA["Domain A reset synchronizer"]
    R --> RB["Domain B reset synchronizer"]
    RA -.-> A
    RB -.-> B
```

**Design considerations.**

- Define synchronous and asynchronous clock relationships, generated clocks and timing constraints. Analyze setup, hold, skew, jitter and uncertainty.
- Use a multi-flop synchronizer for an appropriate single-bit level; use a handshake or robust pulse/toggle scheme for events, respecting event-rate limits.
- For multi-bit data use a handshake with stable payload, asynchronous FIFO or another protocol that guarantees coherency. Independent bit-by-bit synchronizers are not a general bus solution.
- Define reset assertion/release, PLL lock dependencies, RDC and partial-reset behavior. Asynchronous assertion with synchronized deassertion is one common scheme; select it according to the IP requirements.
- Do not use false-path exceptions to hide unsafe crossings.

**FPGA emulation.** Replace ASIC PLLs with FPGA clocking resources and gated clocks with supported clock enables or dedicated gating where appropriate. Coordinate resets across partitions and retain clock relationships relevant to the test. Slower FPGA clocks do not eliminate CDC risks.

**Verification.** Structural CDC/RDC review, static timing analysis (STA), assertions, randomized phase/frequency tests, pulse-loss tests and FIFO data scoreboards. Vivado CDC reports identify crossing structures; they neither measure timing slack nor prove functional correctness. See [verification plan](verification.md#4-clock-reset-and-timing-checks).

**References:** [R1](references.md#r1), [R13](references.md#r13), [R14](references.md#r14).

## 9. Interrupt controller

**Function.** An interrupt controller delivers peripheral and software events to processor cores, applying enable, priority and routing policies. Arm GIC terminology includes software-generated (SGI), private peripheral (PPI) and shared peripheral (SPI) interrupts; SPI in this context is unrelated to Serial Peripheral Interface.

```mermaid
sequenceDiagram
    participant IP as Peripheral
    participant G as Interrupt controller
    participant C as CPU / ISR
    IP->>G: Assert interrupt
    G->>C: Route enabled interrupt
    C->>G: Acknowledge / obtain interrupt ID
    C->>IP: Service and clear source
    C->>G: End interrupt / deactivate as required
```

**Design considerations.** Define interrupt IDs, sensitivity, polarity, affinity, masking, priority and acknowledgment/deactivation ordering. Level-sensitive sources must be serviced appropriately before completion to avoid repeated assertions. GICv3/v4 includes redistributors; earlier GIC versions use different arrangements.

**FPGA emulation.** Carry IRQs between partitions using safe crossings; preserve interrupt IDs, priority and software-visible register behavior. If the interrupt controller is substituted, explicitly exclude its implementation from RTL coverage.

**Verification.** Trigger each interrupt source, confirm target CPU and ID, test simultaneous IRQs, masking/unmasking, nested interrupts, edge/level behavior, spurious IRQ handling and reset.

**References:** [R1](references.md#r1), [R15](references.md#r15).

## 10. Power management

**Function.** System power management controls operating states of SoC domains. Clock gating reduces switching; power gating disconnects power; DVFS changes operating frequency and voltage. Isolation protects active domains from inactive ones; retention preserves selected state where supported.

**Design considerations.** Define legal power states, safe sequencing, dependencies, wake sources, isolation values, retention save/restore, and interaction with reset/clock control. Unified Power Format (UPF, IEEE 1801) expresses power intent separately from RTL.

**FPGA emulation.** A prototype generally cannot reproduce arbitrary ASIC internal supply switching or characterize actual silicon power. Instead, use a functional power-state model, supported clock controls, isolation behavior and retention abstraction when in scope. Record omissions and validate physical power separately.

**Verification.** Exercise legal and illegal state transitions, wake-up, activity during sleep entry, isolated outputs and retained state. Check power-aware simulation and implementation separately from FPGA functional tests.

**References:** [R16](references.md#r16), [R18](references.md#r18).

## 11. Memory map, MMU and SMMU

**Function.** A physical memory map assigns address ranges to ROM, RAM and peripherals. A CPU MMU translates virtual addresses and applies access attributes and permissions. An SMMU/IOMMU translates and protects device-generated memory transactions in systems that implement one.

```mermaid
flowchart LR
    CPU["CPU virtual address"] --> MMU["CPU MMU / TLB"]
    DMA["Device DMA address"] --> SMMU["SMMU / IOMMU"]
    MMU --> FAB["Physical address / interconnect"]
    SMMU --> FAB
    FAB --> RAM["DDR / SRAM"]
    FAB --> IO["MMIO registers"]
```

**Design considerations.** Define address widths, alignment, reserved regions, permissions, memory attributes, page table format, TLB invalidation and fault reporting. CPU virtual addresses, CPU physical addresses and DMA addresses are not interchangeable. Maintain memory ordering and appropriate barriers. Synchronize hardware register maps with firmware, linker scripts and Device Tree.

**FPGA emulation.** Preserve software-visible addresses, interrupts and device descriptions. If a prototype has less memory, define reduced valid ranges; model or bypass an SMMU only when its translation and protection functions are outside the test scope. Do not claim SMMU validation from a bypass.

**Verification.** Test accesses at each region boundary, unmapped accesses, permission faults, address aliasing, CPU/device translation, TLB invalidation and MMIO ordering. Validate Device Tree against hardware and test DMA mapping errors.

**References:** [R1](references.md#r1), [R10](references.md#r10), [R17](references.md#r17), [R19](references.md#r19), [R20](references.md#r20), [R21](references.md#r21).

## System integration example

The following is an illustrative receive path, not a measured portfolio implementation:

1. Firmware initializes clocks, resets, memory and interrupt routing.
2. The OS configures a peripheral via MMIO and allocates a DMA buffer using its DMA API.
3. The driver publishes descriptors with required ordering and starts the engine.
4. The DMA reads/writes through the interconnect and, when present, the SMMU.
5. Data reaches DDR; the DMA records completion and raises an interrupt.
6. The CPU services the interrupt, performs necessary DMA synchronization and processes the buffer.
7. Software returns the buffer to the engine only after consumption.

For an illustrative 16-channel, 8 kHz, 16-bit audio configuration, one direction requires 16 × 8,000 × 2 = 256,000 bytes/s of raw sample payload; bidirectional aggregate payload is 512,000 bytes/s before protocol overhead. A 10 ms frame contains 2,560 bytes per direction. This calculation is an engineering example, not a measured PBX result or a claim about a specific board.

## Portfolio connections

| Case study | Relevant architecture concepts | Evidence boundary |
| --- | --- | --- |
| [MicroBlaze Embedded Linux](../../projects/01-microblaze-uclinux/README.md) | Soft CPU, boot, memory and hardware/software integration | Academic uClinux project; implementation evidence pending. Do not assume a CPU MMU is present. |
| [FPGA and IP PBX](../../projects/02-fpga-ip-pbx/README.md) | Register/data plane integration, DMA and peripheral interfaces as relevant design topics | Draft; exact hardware, DMA implementation and measurements pending review. |
| [FPGA Camera System](../../projects/03-fpga-camera-system/README.md) | Streaming pipelines and memory bandwidth as potential topics | Proposed entry; not verified implementation. |
| [KV260 Edge AI](../../projects/04-kv260-edge-ai/README.md) | Embedded Linux, acceleration and data movement | Case study documentation pending review; accelerator configuration and results not asserted here. |
| [Chip Lab IDE](../../projects/05-chip-lab-ide/README.md) | Reproducible FPGA builds and automation | Draft; workflow evidence pending. |
| [CDC RAM UART](../../projects/06-cdc-ram-uart/README.md) | 20 MHz write and 10 MHz read/UART domains; CDC and scoreboards | Practice lab; verified reports/results pending. |
| [RISC-V SoC](../../projects/07-riscv-soc/README.md) | Soft CPU, memory map and peripheral integration | Planned PicoRV32 educational lab. |
| [Blackfin Embedded IP PBX](../../projects/08-blackfin-ip-pbx/README.md) | SPORT/TDM, DMA, Si32260 control, uClinux and Asterisk | Embedded integration experience described; precise fitted processor, wiring, configurations and measured results remain to be verified. |

These links illustrate how architectural principles relate to existing portfolio topics. They do not establish experience with every SoC block, ASIC sign-off, or multi-FPGA emulation. See the individual cases for their current evidence status.

## Related documents

- [FPGA emulation and verification plan](verification.md)
- [Reference catalog](references.md)
- [Portfolio index](../../README.md)
