# Zynq UltraScale+ MPSoC

[Processor and SoC architecture](../../)

## Engineering context

SmartCamera / Kria KV260 edge-AI development, including Yocto Linux and DPU integration. The reference architecture describes the device family rather than every subsystem used in that project.

[Smart Camera on Kria KV260](../../../../projects/06-smart-camera/) · [KV260 board](../../../../development-boards/kria-kv260/)

## Architecture

<p align="center">
  <img src="mpsoc-architecture.svg" alt="Conceptual Zynq UltraScale+ MPSoC architecture with application and real-time processors" width="650">
</p>

*Simplified logical view; GPU, codec and other fixed blocks vary by device SKU and platform.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| APU | Arm Cortex-A53 application processors, cache hierarchy and MMU for rich operating systems. |
| RPU | Arm Cortex-R5F real-time processors with tightly coupled memory; use supported split/lockstep modes according to platform requirements. |
| System management | Full-power and low-power domains, platform management and boot firmware. |
| Memory / interconnect | DDR, on-chip memory and PS/PL AXI interfaces including HPM, HP and HPC with appropriate access/coherency configuration. |
| Graphics and codecs | Mali GPU and hardened video codec availability is device-specific; these are distinct from neural inference accelerators. |
| Programmable logic | Custom RTL, streaming video processing, DMA and optional DPU IP integrated into the selected accelerator platform. |

## Integration considerations

- Select the correct PS/PL port for control, memory bandwidth and coherency attributes.
- Coordinate boot firmware, Linux device tree, accelerator platform, drivers and compiled model/runtime versions.
- DPU inference, video codec and CPU preprocessing/postprocessing are distinct functions; measure each stage and total application latency.
- Do not assume that GPU, VCU, RPU or every PL interface was exercised in the KV260 project.

## Manufacturer references

- [AMD UG1085 — System block diagram](https://docs.amd.com/r/en-US/ug1085-zynq-ultrascale-trm/System-Block-Diagram)
- [AMD KV260 DS986 — Product details](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Product-Details)

