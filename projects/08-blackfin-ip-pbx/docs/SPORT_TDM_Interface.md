# SPORT, PCM and TDM Interface

## Data plane
The Blackfin SPORT is a synchronous serial interface suited to continuous sampled-data streams. In a multichannel arrangement, slots in each frame can carry distinct voice channels. The exact SPORT and Si32260 timing configuration must be validated against schematic, register values, and captured waveforms.

```text
Si32260 PCM data <----> SPORT RX/TX <----> DMA buffers <----> software audio pipeline
                      clock + frame sync
```

## Configuration checklist
- Identify clock master, bit clock, and frame-sync polarity/edge.
- Record PCM companding/linear format, word length, sample rate, and bit order.
- Map TX and RX time slots to the correct Si32260 channels.
- Check that SPORT data framing is compatible with the Si32260 PCM timing.
- Verify reset, enable, and initialization order before streaming.
- Capture an oscilloscope/logic-analyzer trace for clock, frame sync, TX, and RX.

## Illustrative throughput calculation — not a measured project result
For **N** active channels, **b** transmitted bits per sample, and **f_s** samples/s:

```text
Payload rate (one direction) = N × b × f_s
```

For 16 channels × 8 bits × 8 kHz = **1.024 Mbit/s payload per direction**. This is **only a hypothetical example**, not a confirmed channel count or serial clock rate. Actual SPORT bit-clock demand depends on total frame slots, slot widths, and framing.

## Interview talking points
- Why TDM is useful for multiple voice channels.
- How to debug wrong slot mapping and distorted audio.
- How sample-clock mismatch causes slips and buffer drift.
- What happens when frame sync changes relative to the sampling edge.
