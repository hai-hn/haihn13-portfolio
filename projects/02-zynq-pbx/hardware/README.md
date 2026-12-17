# Vivado hardware design

[Project overview](../) · [Open full-size diagram](vivado-pbx.svg)

![Proposed Zynq PBX block design](vivado-pbx.svg)

This proposal targets eight dual-channel Si32260 modules. Board routing, package pins, clock source and electrical loading still require schematic review. No Vivado implementation or timing results are claimed.

## IP Integrator connections

| Source | Destination | Purpose |
|---|---|---|
| PS M_AXI_GP0 | Control SmartConnect S00 | Register access |
| Control M00, M01, M02 | AXI Quad SPI, AXI GPIO, AXI DMA S_AXI_LITE respectively | AXI4-Lite control |
| DMA M_AXI_MM2S, M_AXI_S2MM, M_AXI_SG | Memory SmartConnect S00, S01, S02 | Read playback, write capture, access descriptor rings |
| Memory SmartConnect M00 | PS S_AXI_HP0 | DDR access |
| DMA M_AXIS_MM2S | pcm_tdm_bridge S_AXIS | Playback to phones |
| pcm_tdm_bridge M_AXIS | DMA S_AXIS_S2MM | Capture from phones |
| S2MM, MM2S, SPI, GPIO interrupts | xlconcat bits 0–3 to IRQ_F2P | Tie bits 15–4 low with xlconstant |

Use FCLK_CLK0 at 100 MHz for both interconnects, PS AXI ports, DMA including SG, peripherals and stream interfaces. Configure proc_sys_reset for active-low FCLK_RESET0_N. Synchronize reset release separately to PCLK. Hold the line modules in reset until clocks are stable and keep chip selects inactive during startup.

## Backplane signals

| Signal at Si32260 | PL direction | Connection |
|---|---|---|
| SCLK, SDI, SDO | Out, out, in | Standard SPI clock, MOSI, MISO. Check deselected SDO is high impedance before sharing. |
| CSB[7:0] | Out | One active-low select per module. Select channel A or B in the SPI command. |
| RSTB | Out | Shared AXI GPIO output with a defined reset state |
| INTB[7:0] | In | One synchronized input per module. Read interrupt status to identify the channel and event. |
| PCLK | In | External 2.048 MHz fanout to PL clock input and all modules |
| FSYNC, DRX | Out | Frame pulse and serialized playback data |
| DTX | In | Shared capture bus. Each channel must release the bus outside its assigned slot. |

## Custom RTL inside pcm_tdm_bridge

1. **pcm_timing** counts 256 PCLK cycles per 125 µs frame and generates 8 kHz FSYNC. Align the first bit with the programmed SLIC offsets.
2. **tx_async_fifo** crosses from AXI to PCLK. **pcm_tx** shifts each pair of samples onto DRX, channel A first. On underrun transmit linear silence and latch a fault.
3. **pcm_rx** collects DTX samples into pairs. **rx_async_fifo** crosses back to AXI. Latch overflow and preserve frame alignment if the reader falls behind.
4. **axis_framer** uses 32-bit beats with A in bits 15–0 and B in bits 31–16. Hold data and TLAST stable while stalled. Assert capture TLAST every 64 accepted words and check playback TLAST at the same boundary. Expose faults to an ILA during bring-up.

For module index *i* from 0 through 7, assign slots *2i* and *2i + 1* in both directions. Module 1 uses slots 0 and 1. Module 8 uses slots 14 and 15. Each direction carries 8 words per frame and 256 bytes per millisecond. All 256 bit periods are allocated.

## Bring-up order

Start with a PCM loopback and unique channel patterns. Check FSYNC spacing, slot order, FIFO resets, random AXI stalls and packet boundaries. Then verify SPI readback and IRQ on one module before enabling all eight. Check PCLK skew, DTX bus turnaround and setup/hold at the connectors under full load.

[AMD AXI DMA PG021](https://docs.amd.com/r/en-US/pg021_axi_dma/Clocking) · [Si3226x PCM datasheet](https://www.mouser.com/datasheet/2/368/si3226x-pcm-datasheet-1800071.pdf)
