# Technical references

Primary reference catalog for [SoC Architecture and Integration](README.md) and its [verification plan](verification.md). Links were checked against official publisher pages or indexed publisher documents on 16 December 2026. The listed versions are examples where identifiable, not a requirement to use the newest release. Consult the version corresponding to the implemented device, toolchain and software. Full specification PDFs may require navigating the publisher's download page or accepting access terms.

## R1

**AMD — Zynq 7000 SoC Technical Reference Manual (UG585).** [Official manual](https://docs.amd.com/r/en-US/ug585-zynq-7000-SoC-TRM). See application processing unit, PS interconnect, system addresses, DDR, interrupt, clocks and reset. Concrete AXI-based SoC example.

## R2

**Arm — AMBA specifications.** [Official specification index](https://www.arm.com/architecture/system-architectures/amba/amba-specifications). Select AXI, AXI-Stream, APB, AHB, ACE or CHI according to protocol version. Use the individual specification for channel rules, ordering and coherence.

## R3

**Analog Devices — ADSP-BF533 Blackfin processor.** [Product page and datasheet](https://www.analog.com/en/products/adsp-bf533.html). Processor architecture, memory and signal-processing interfaces. Device reference; not confirmation of the fitted part on a portfolio board.

## R4

**Arm — Mali GPU OpenGL ES 3.x Developer Guide.** [Official PDF](https://developer.arm.com/-/media/developer/Graphics%20and%20Multimedia/Developer%20Guides%20-%20PDFs/arm_mali_gpu_opengl_es_3-x_developer_guide_en.pdf#page=15). Section 1.5 introduces Mali GPU hardware families. Historical example, not an exhaustive description of modern GPUs.

## R5

**AMD — Versal Programmable Network on Chip and Integrated Memory Controller (PG313).** [Overview](https://docs.amd.com/r/en-US/pg313-network-on-chip/Overview). Read NoC functions, addressing, routing, QoS and integrated memory controller. Device-specific example.

## R6

**NVIDIA — NVDLA Hardware Architectural Specification.** [Official architecture](https://nvdla.org/hwarch.html). Inference accelerator datapath, processing blocks and memory interfaces.

## R7

**AMD — Vitis AI Documentation.** [Release index](https://xilinx.github.io/Vitis-AI/). Choose the applicable release for DPU/accelerator deployment and hardware/software integration; support varies by platform and release.

## R8

**AMD — PG313 DDR Memory Controller.** [Official controller chapter](https://docs.amd.com/r/en-US/pg313-network-on-chip/DDR-Memory-Controller). Controller scheduling, QoS, interface support and ECC.

## R9

**AMD — AXI DMA LogiCORE IP Product Guide (PG021).** [Feature summary](https://docs.amd.com/r/en-US/pg021_axi_dma/Feature-Summary). DMA modes, descriptors and memory-mapped/streaming interfaces.

## R10

**Linux Kernel — Dynamic DMA mapping Guide (Linux 6.1).** [Official documentation](https://docs.kernel.org/6.1/core-api/dma-api-howto.html). CPU/device address distinctions, coherent versus streaming mappings and synchronization requirements.

## R11

**PCI-SIG — PCI Express specifications.** [Official specification directory](https://pcisig.com/specifications). Select the relevant PCIe revision; some detailed documents may require membership or other access.

## R12

**AMD — AXI to APB Bridge Product Guide (PG073).** [Product specification](https://docs.amd.com/r/en-US/axi_apb_bridge/Product-Specification?contentId=pnE0B1RB8sUjMjHQit1L0g). Concrete AXI4-Lite-to-APB bridge architecture and transaction behavior.

## R13

**AMD — Vivado Design Analysis and Closure Techniques (UG906).** [Report Clock Domain Crossings](https://docs.amd.com/r/en-US/ug906-vivado-design-analysis/Report-Clock-Domain-Crossings). Structural crossing analysis and report interpretation.

## R14

**AMD — UltraFast Design Methodology (UG949).** [Official guide](https://docs.amd.com/r/en-US/ug949-vivado-design-methodology). FPGA resource, clocking, CDC constraints and timing closure methodology.

## R15

**Arm — Generic Interrupt Controller Architecture Specification, v3 and v4 (IHI0069).** [Official specification landing page](https://support.arm.com/documentation/ihi0069/latest/). Distributor, Redistributor, CPU interface, interrupt routing and lifecycle. Download the PDF for detailed semantics; earlier GIC versions differ.

## R16

**Linux Kernel — Runtime Power Management Framework.** [Official documentation](https://docs.kernel.org/power/runtime_pm.html). Device runtime sleep/resume, software callbacks and state transitions.

## R17

**Linux Kernel — Memory barriers.** [Official documentation](https://docs.kernel.org/core-api/wrappers/memory-barriers.html). Ordering, CPU/device memory interactions and software synchronization.

## R18

**IEEE — IEEE 1801-2024, low-power energy-aware systems (UPF).** [Official standard record](https://ieeexplore.ieee.org/abstract/document/10910082). Power intent, isolation, retention and power-aware design/verification concepts.

## R19

**Linux Kernel — Page Tables.** [Official documentation](https://docs.kernel.org/mm/page_tables.html). Virtual-memory translation and page-table structure.

## R20

**Arm — System Memory Management Unit Architecture Specification (IHI0070, revision G.a).** [Official PDF](https://documentation-service.arm.com/static/66c5c097882fec713ef4a8ff#page=2). SMMU architecture and device address translation.

## R21

**Linux Kernel — Linux and the Devicetree.** [Official documentation](https://docs.kernel.org/devicetree/usage-model.html). Hardware description, early boot and device population.

[Back to architecture](README.md) · [Verification plan](verification.md)
