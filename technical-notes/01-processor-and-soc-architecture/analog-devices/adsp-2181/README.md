# ADSP-2181 — Fixed-Point DSP

[Processor and SoC architecture](../../)

## Engineering context

Undergraduate thesis using ADSP-2181 and AD73322 for digital signal processing. Original thesis files and implementation evidence have not yet been published.

Historical academic project — archive pending.

## Architecture

<p align="center">
  <img src="adsp-2181-architecture.svg" alt="Conceptual ADSP-2181 DSP organization" width="650">
</p>

*Functional overview, not the original thesis schematic.*

| Subsystem | Architecture and engineering relevance |
|---|---|
| DSP core | 16-bit fixed-point datapath with arithmetic, multiply-accumulate and shifting functions. |
| Addressing | Data address generators and program sequencer support regular DSP loops and memory access patterns. |
| Memory | Separate on-chip program and data RAM with parallel-access DSP architecture. |
| Serial interfaces | Two SPORT interfaces support serial data exchange with compatible codecs and peripherals. |
| DMA / expansion | Internal DMA and byte DMA support memory transfers and external storage interfaces. |
| Timing | Programmable timer and interrupts support periodic sampling and real-time processing. |

## Integration considerations

- For sampled-signal processing, derive the processing budget from the sampling rate and number of channels.
- Scaling, saturation and rounding affect fixed-point numerical behavior; compare against a reference model.
- Confirm the AD73322 wiring, sample rates, algorithm and original development tools from thesis material before claiming details.

## Manufacturer references

- [Analog Devices — ADSP-2181 product information](https://www.analog.com/en/products/adsp-2181.html)
- [ADSP-2181 data sheet](https://www.analog.com/media/en/technical-documentation/data-sheets/adsp-2181.pdf)

