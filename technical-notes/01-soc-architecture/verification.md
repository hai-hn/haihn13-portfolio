# FPGA emulation and verification plan

Companion to [SoC Architecture and Integration](README.md). This is a proposed engineering workflow and acceptance checklist, not a report of executed tests.

## 1. Define scope and interfaces

- Freeze the RTL revision, IP versions, configuration, address/IRQ map, clock/reset specification and required software image.
- Identify the design under test (DUT), reference model and environmental dependencies.
- List each ASIC-specific macro or interface. For every replacement, capture its functional contract, latency differences, unmodeled features and the tests affected.
- Define target FPGA resource and clock budgets, inter-device link bandwidth, observable checkpoints and required regressions.

| ASIC subsystem | Typical FPGA treatment | Verification limit |
| --- | --- | --- |
| CPU RTL | Synthesize original RTL, or substitute hard CPU/ISS for a scoped software test | Substitute cannot establish original CPU RTL correctness |
| SRAM/ROM | BRAM/URAM or external memory with adapter | Check byte enables, read latency, collision semantics and initialization |
| PLL/clock gating | FPGA PLL/MMCM and supported clock controls | ASIC jitter, clock-tree behavior and physical power not reproduced |
| DDR controller/PHY | FPGA DDR IP or memory transactor | Simplified model excludes original PHY and DRAM timing |
| PCIe PHY | FPGA hard IP or host transactor | Original analog/link implementation may not be exercised |
| Power domains | Functional state, isolation and retention models | Does not establish ASIC power consumption or electrical behavior |

## 2. Integration workflow

```mermaid
flowchart TD
    A["Freeze RTL and platform contract"] --> B["Inventory IP / clocks / resets / memories"]
    B --> C["Create FPGA adaptation wrappers"]
    C --> D["Partition and assign FPGA resources"]
    D --> E["Synthesis / implementation / STA / CDC"]
    E --> F["Bitstream and software image"]
    F --> G["Clock / reset / memory smoke tests"]
    G --> H["Boot firmware and OS"]
    H --> I["IP tests and system traffic"]
    I --> J["Regression results and coverage"]
    J --> K{"Acceptance criteria met?"}
    K -->|No| L["Reproduce and isolate failure"]
    L --> C
    K -->|Yes| M["Versioned release and evidence"]
```

For multi-FPGA builds, prefer cuts at transaction interfaces rather than tightly coupled combinational paths. Estimate utilization per FPGA (LUT, FF, RAM, DSP, clock and I/O resources), traffic in both directions, pin count, multiplexing ratio and achievable link rate. Maintain timing assumptions, transaction order, backpressure, reset sequencing and debug visibility. Re-evaluate partitioning when a link becomes the throughput bottleneck.

A prototype is usually slower than target silicon. Compare architectural correctness and workload behavior, avoiding unqualified extrapolation of absolute latency, throughput or power to ASIC silicon.

## 3. Verification matrix

All items below are planned checks. Record actual tool versions, build identifiers, test seeds, status, logs and deviations when executed.

| Subsystem | Directed test | Stress / negative test | Required evidence |
| --- | --- | --- | --- |
| CPU and SMP | Reset vector, boot, interrupt, shared-memory exchange | Atomics, concurrent cores, exceptions | Boot trace, architectural scoreboard |
| GPU/DSP | Known input/output vectors | Overflow, frame boundary, concurrent buffers | Reference model comparison |
| AI accelerator | Single known inference or operation | Boundary shapes, quantization, invalid command | Numeric error/tolerance and completion trace |
| AXI/NoC | Read/write known locations | Backpressure, outstanding IDs, errors, congestion | Protocol assertions and scoreboards |
| DDR | Initialization and read/write patterns | Burst contention, recovery, ECC injection if supported | Controller status and data scoreboard |
| DMA/PCIe | One transfer, enumerate endpoint if present | Ring wrap, errors, reset mid-transfer | Descriptor/IRQ logs, byte comparison |
| APB/peripherals | Read reset values, write/read, loopback | Wait states, unmapped addresses, protocol errors | Register and bus traces |
| Clock/reset | All domain resets release safely | Async phase, short pulses, one-domain reset | CDC/RDC review, STA, functional tests |
| GIC | Each source and target CPU | Priority, mask, simultaneous interrupts | IRQ ID and service trace |
| Power | Sleep/wake functional sequence | Invalid transition, activity during sleep | Power-state assertions; separate physical checks |
| MMU/SMMU | Translation and valid access | Unmapped/permission faults, TLB maintenance | Fault records and address scoreboard |

## 4. Clock, reset and timing checks

Representative Vivado Tcl commands (after opening the synthesized or implemented design as appropriate):

```tcl
report_clocks
report_clock_interaction
report_cdc -details
report_timing_summary
report_clock_utilization
report_exceptions
```

Review constraints for every domain and interface; inspect setup and hold slack in the implemented design, unconstrained paths, clock interaction and CDC structure. Justify every asynchronous exception and waiver. Review reset crossings separately; a clean CDC report alone is not a complete RDC sign-off. See AMD [UG906 and UG949](references.md#r13).

For the [CDC RAM/UART lab](../../projects/06-cdc-ram-uart/README.md), use a 20 MHz producer and a 10 MHz consumer. Compare an unsafe short pulse crossing with an appropriate synchronized event scheme. For multi-bit streaming, use an asynchronous FIFO or a protocol that guarantees coherent payload transfer. Check no lost, repeated or reordered accepted samples; exercise phase offsets, bursts, full/empty and reset during traffic. Respect FIFO capacity and UART throughput when choosing stimulus. Save CDC reports before and after mitigation; use ILA captures as complementary observation, not as proof of metastability immunity.

## 5. Software bring-up and debug checkpoints

| Stage | Minimum checkpoint | If it fails |
| --- | --- | --- |
| Clock/reset | Clocks present, reset released as specified | Check lock, enables, reset synchronizers |
| CPU/ROM | First instruction fetch at expected address | Inspect reset vector and bus response |
| SRAM/DDR | Memory patterns pass; initialization ready | Check address decoding and memory interface |
| Bootloader | Console and image loading | Confirm UART clock, memory and image address |
| Kernel | Early console and device enumeration | Review linker/boot arguments, Device Tree and IRQ map |
| Drivers | MMIO accesses, interrupts and DMA working | Compare register map, mapping/ownership and IRQ acknowledgment |
| Application | End-to-end functional workload | Check buffering, concurrency and performance counters |

Non-MMU systems use their own boot/software model; do not assume a Linux configuration requires or provides virtual memory in every case.

## 6. Acceptance and evidence

- Pass all mandatory directed and stress tests within the specified emulation scope; unexplained failures are not accepted.
- Report assertion failures, protocol errors, coverage goals and any uncovered scenarios, with justified waivers.
- Constrain and close the actual FPGA implementation timing for its documented clock targets; track CDC/RDC findings separately.
- Log throughput/latency with workload, clock, payload and measurement method. Do not publish estimated values as measured results.
- Archive RTL commit identifiers, adaptation manifests, constraints, synthesis/implementation reports, bitstreams, software versions, test scripts and sanitized logs with a release identifier.
- Keep reproducible scripts and share only approved intellectual property. Distinguish FPGA results from ASIC timing, physical and power sign-off.

[Back to architecture](README.md) · [Technical references](references.md)
