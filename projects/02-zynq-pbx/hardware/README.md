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

## SPI control and module selection

[![Shared SPI, individual chip selects and interrupt routing](spi-control.svg)](spi-control.svg)

Use one AXI Quad SPI instance in standard mode. Connect SS[7:0] directly to the eight active-low CSB inputs. Keep all selects high when idle and allow at most one low during transfers. The selected chip serves two channels. Use the channel field of the SPI command to address A or B independently. PCM streaming continues during register access.

| Si32260 signal | 60-pin IC pin | Connection |
|---|---:|---|
| SCLK | 31 | Shared SPI clock |
| SDI | 33 | Shared MOSI from FPGA |
| SDO | 32 | Shared MISO to FPGA, high impedance when deselected |
| CSB | 30 | One select per socket |
| RST | 13 | Shared active-low reset, labelled RSTB on the backplane |
| INTB/DTXENB | 14 | Select interrupt function, one open-drain line and pull-up per socket |

The proposed control interface needs 20 PL signals including reset and interrupts, excluding PCM. Verify the connector exposes separate interrupt lines. If INTB is wired together, poll all installed chips on interrupt. Confirm pin function, pull-up voltage, SPI mode, SCLK rate and CS timing before implementation. See [Si32260/1 Rev. 1.4, pages 42–43](https://www.mouser.com/datasheet/2/368/si3226x-pcm-datasheet-1800071.pdf#page=42).

### Locating a line event

1. Synchronize each INTB independently through two flip-flops in the GPIO clock domain. This assumes the source holds its request until serviced. Capture short pulses separately if required.
2. Route the GPIO change interrupt through xlconcat. Read the synchronized levels at startup and on each interrupt. Use the inverted low byte masked by installed sockets to find every pending module.
3. For example, GPIO input 0xF7 indicates module 4. Drive SS[7:0] to 0xF7 during its transaction. Check both channels. An off-hook on B maps to FXS 8 and PCM slot 7.
4. Service and clear events according to the device register definitions. Acknowledge the GPIO interrupt and rescan pending levels before returning. Bound retries and report a stuck-low line.

### Hardware checks

Probe SCLK, MOSI, MISO, SS and synchronized INTB using an ILA. Check idle selects, one selected device, simultaneous requests on two sockets, events on both channels of one chip and an interrupt already active at reset release. Verify MISO turnaround electrically on the populated backplane.

## Custom RTL inside pcm_tdm_bridge

[![Full-duplex PCM bridge, clock boundaries and 16-slot frame map](pcm-tdm-bridge.svg)](pcm-tdm-bridge.svg)

The diagram shows the two interfaces of one AXI DMA and the two directions of the same eight SLICs. The proposed bridge uses a complete frame as the unit of clock crossing.

1. **pcm_timing** counts 256 PCLK cycles per 125 µs frame and generates 8 kHz FSYNC. Align the first bit with the programmed SLIC offsets.
2. **tx_async_fifo** crosses from AXI to PCLK. **pcm_tx** shifts each pair of samples onto DRX, channel A first. On underrun transmit linear silence and latch a fault.
3. **pcm_rx** collects DTX samples into pairs. **rx_async_fifo** crosses back to AXI. Latch overflow and preserve frame alignment if the reader falls behind.
4. **axis_framer** uses 32-bit beats with A in bits 15–0 and B in bits 31–16. Hold data and TLAST stable while stalled. Assert capture TLAST every 64 accepted words and check playback TLAST at the same boundary. Expose faults to an ILA during bring-up.

For module index *i* from 0 through 7, assign slots *2i* and *2i + 1* in both directions. Module 1 uses slots 0 and 1. Module 8 uses slots 14 and 15. Each direction carries 8 words per frame and 256 bytes per millisecond. All 256 bit periods are allocated.

### PCM timing and frame alignment

[![PCM timing showing all 16 slots and the TS15 to TS0 transition](pcm-timing.svg)](pcm-timing.svg)

Read the signal names from the SLIC perspective. DRX carries playback from the FPGA. DTX carries capture to the FPGA. The bit labels identify positions, not identical audio values.

- **Clock 255** completes channel B of module 8 with bit 0. On the next rising edge the FPGA asserts FSYNC for one clock and launches bit 15 of module 1 channel A. This proposal assumes zero offset between sync and the first MSB. Confirm both SLIC start counts and the selected PCM mode before fixing RTL offsets.
- **Falling PCLK** samples FSYNC and DRX at the SLIC. The proposed FPGA input register captures DTX on that same edge. Constrain its path into rising-edge logic as a half-cycle transfer.
- **Timing budget** at 50% duty gives 244.14 ns between opposite edges before delays. Include clock skew, duty-cycle variation, I/O delays and board loading. Check DTX release and enable at each module handoff, especially at the frame boundary.

Timing reference — [Si32260/1 Rev. 1.4, Table 9 and Figure 3](https://www.mouser.com/datasheet/2/368/si3226x-pcm-datasheet-1800071.pdf#page=12). The waveform illustrates the planned configuration. No simulation or board capture has been performed.

### Frame buffers and state machines

Each asynchronous FIFO stores 16 complete 256-bit frames, equivalent to 2 ms of capacity per direction. This initial depth needs validation against worst-case DMA service gaps. Use independent-clock XPM FIFOs with first-word fall-through. Gate reads on valid data and writes on available space. Wait for reset-busy outputs to clear in their respective domains.

| Block | State or condition | Action |
|---|---|---|
| TX packer | Accepted beat i within a frame | Write bits 32i through 32i+31. Commit on beat 7 including the current word. Apply backpressure before losing data. |
| TX scheduler | PREFILL / RUN / SILENCE | Prefetch into a shadow buffer. At bit 0 load the next frame or substitute 256 zero bits. Latch underflow after playback starts. |
| TX shift register | First bit of each slot | Drive sample bit 15 immediately, then bits 14 through 0. The load consumes no extra bit period. |
| RX scheduler | ALIGN / COLLECT | Begin at frame start. Shift in DTX every bit and save each completed sample in its assigned half-word. |
| RX scheduler | COMMIT / DROP | At bit 255 include the current DTX bit in the FIFO write. If full, discard the entire frame and latch overflow. Start the next frame without a dead cycle. |
| RX unpacker | Output stalled | Keep the current word, TVALID and TLAST unchanged until accepted. |

Use independent modulo-64 AXI beat counters for playback and capture. Count only successful handshakes. Flag early or missing playback TLAST. The PCM counter runs continuously regardless of AXI readiness. Synchronize persistent single-bit fault flags into the AXI domain before probing with an AXI-clocked ILA.

### Simulation checks before synthesis

- Drive an incrementing frame number and a unique slot ID in each sample. Verify the first and last bits of every slot and loop DRX back to DTX with a known delay.
- Vary the relative phase of the two clocks. Check 256 PCLK cycles between frame starts and eight words per frame.
- Stall capture at beat 63 and verify stable TLAST. Force FIFO overflow and playback underflow independently. Verify channel order after recovery.
- Reset during a packet, flush both paths and check restart at slot 0. Verify actual SLIC clock edges and frame offset against the selected hardware before pin assignment.

## Bring-up order

Start with a PCM loopback and unique channel patterns. Check FSYNC spacing, slot order, FIFO resets, random AXI stalls and packet boundaries. Then verify SPI readback and IRQ on one module before enabling all eight. Check PCLK skew, DTX bus turnaround and setup/hold at the connectors under full load.

[AMD AXI DMA PG021](https://docs.amd.com/r/en-US/pg021_axi_dma/Clocking) · [Si3226x PCM datasheet](https://www.mouser.com/datasheet/2/368/si3226x-pcm-datasheet-1800071.pdf)
