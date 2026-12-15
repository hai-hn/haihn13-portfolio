# DMA architecture and real-time buffering

The voice port serves a periodic sample stream; DMA transfers blocks between SPORT and memory while the processor is free to run control and VoIP software. The details below are a device-reference analysis and example architecture, not recovered project code.

## BF533 hardware DMA resources

The family provides eight peripheral DMA channels and two memory-to-memory streams. The default peripheral assignment in Hardware Reference Ch. 9, Table 9-16 is:

| Peripheral | Default channel |
| --- | ---: |
| SPORT0 RX | 1 |
| SPORT0 TX | 2 |
| SPORT1 RX | 3 |
| SPORT1 TX | 4 |

Assignments can be changed through peripheral mapping. Confirm the actual driver configuration before calling any of these the project channels.

## Data path and control

```mermaid
flowchart LR
  S["SPORT RX"] --> R["Peripheral DMA (memory write)"]
  R --> RB["RX buffer A/B"]
  RB --> V["Software audio pipeline"]
  V --> TB["TX buffer A/B"]
  TB --> T["Peripheral DMA (memory read)"]
  T --> O["SPORT TX"]
```

- DMA_CONFIG establishes direction, transfer width, 1D/2D mode, completion interrupt and flow mode.
- START_ADDR, X_COUNT and X_MODIFY describe a contiguous or strided transfer; 2D mode adds Y_COUNT/Y_MODIFY.
- Autobuffer mode repeats its programmed work unit without a descriptor fetch. Descriptor array/list modes load transfer parameters from memory and can link buffers.
- Completion and error state must be acknowledged/checked; buffer reuse must respect hardware/software ownership.
- The SPORT packed versus unpacked slot mode changes DMA buffer shape. Do not equate an 8-bit PCM wire sample to an 8-bit memory access without checking the peripheral interface requirements.

## Example buffer sizing and latency (not a measured result)

For a hypothetical 16-channel 8 kHz narrowband stream, 80 samples per channel per buffer gives a 10 ms period. If each active channel occupies one 16-bit memory container:

- 80 x 16 = 1,280 memory words per direction per period.
- 1,280 x 2 = 2,560 bytes per period per direction.
- A two-buffer scheme consumes 5,120 bytes per direction, 10,240 bytes total excluding headers and descriptors.
- One completion per period gives 100 RX and 100 TX completion events per second if both directions use separate IRQs. Interrupt rate depends on the descriptor and interrupt configuration.
- A larger period reduces service frequency but increases buffering latency; it does not determine end-to-end RTP latency by itself.

## Correctness hazards

| Risk | Design response |
| --- | --- |
| CPU reads a partially written buffer | Hand over ownership only after DMA completion; track buffer index/generation |
| CPU reuses TX buffer too early | Keep DMA-owned region immutable until it completes |
| Cache incoherency | Use the platform-appropriate DMA allocation/synchronization API; verify DMA accessibility and alignment |
| Wrong slot packing | Match active-channel mask, DMA transfer width and interleaving |
| Missed interrupt / scheduling delay | Track monotonic completion counters and overrun/underrun events |
| Bus contention | Evaluate memory bank placement, other DMA traffic and service-time measurements |

Reference: [BF533 Hardware Reference](https://www.analog.com/media/en/dsp-documentation/processor-manuals/adsp-bf533_hwr_rev3.6.pdf), Ch. 9 (including Table 9-16) and Ch. 12 (multichannel data packing, p. 12-64). Actual buffers, descriptors, IRQ rate and CPU usage are pending driver source or measurements.
