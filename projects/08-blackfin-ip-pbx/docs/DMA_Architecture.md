# DMA Architecture and Real-Time Buffering

## Why DMA?
SPORT receives and transmits data continuously. Servicing every individual sample with CPU interrupts adds overhead and makes latency sensitive to software scheduling. A DMA-based design moves chunks of samples between peripheral and memory; CPU interrupts can occur at buffer boundaries rather than on every sample.

## Conceptual flow

```text
RX: Si32260 -> SPORT RX -> DMA -> RX buffer -> voice processing
TX: voice processing -> TX buffer -> DMA -> SPORT TX -> Si32260
```

## Engineering considerations
- Circular/ping-pong buffers and ownership transitions.
- Proper DMA configuration, channel mapping, word size, and memory stride.
- Correct treatment of cache coherency and DMA-visible memory, if applicable to the platform/configuration.
- Overrun/underrun detection and recovery.
- Bounded work in interrupt context.
- Synchronization between DMA buffer completion and the software audio pipeline.
- RX/TX alignment for full-duplex traffic.

## Illustrative interrupt rate
With **8 kHz** audio and **80 samples per channel per DMA period**, a period covers **10 ms**, implying **100 buffer periods/s per direction**, independent of channel count in a properly aggregated TDM frame. This is a design illustration, **not** an observed interrupt rate or a verified buffer configuration of this project.

## Interview question
**Why DMA instead of interrupt-per-sample?**

> DMA reduces CPU servicing overhead and provides more predictable continuous data movement. I would manage buffers at defined boundaries, monitor underrun/overrun, and measure latency under realistic call load.

## Evidence to add
Actual DMA register/descriptor setup, ISR/handler flow, buffer allocation, and measured CPU utilization.
