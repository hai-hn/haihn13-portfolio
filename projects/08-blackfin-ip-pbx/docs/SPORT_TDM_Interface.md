# Blackfin SPORT, PCM and TDM integration

## Full-duplex sample transport

The ADSP-BF531/532/533 family has two synchronous serial ports. Each can transmit and receive data independently, and supports multichannel TDM and DMA. In ordinary serial modes separate receive/transmit clocks and frame sync signals exist; in multichannel operation the rules are different.

### Important BF533 multichannel behavior

| Function | SPORT signal / setting |
| --- | --- |
| Shared bit clock for TX and RX | RSCLK; can be an input or internally generated |
| Start-of-frame reference for both TX and RX | RFS; can be an input or internally generated |
| Transmit data valid | TFS output becomes active only for enabled TX slots; **not a second frame-clock input** |
| SLIC-to-host PCM | SLIC DTX -> SPORT DRxPRI |
| Host-to-SLIC PCM | SPORT DTxPRI -> SLIC DRX |

In a multichannel-only design, the BF533 manual recommends leaving TSCLK disconnected; do not short the SPORT TFS output to an external FSYNC driver. Verify actual board wiring, clock-master selection, pin muxing and the operating mode. The IP04/IP08 references show discrete PCM-clock and frame-sync wiring, but their values cannot be assumed for this board.

## Illustrative data-flow diagram (not recovered schematic)

```mermaid
flowchart LR
  CLK["Common bit clock + frame reference"] --> S["Si32260 PCM/TDM"]
  CLK --> B["Blackfin SPORT RSCLK/RFS"]
  S -->|DTX to DRxPRI| B
  B -->|DTxPRI to DRX| S
  B <-->|Separate RX and TX DMA| M["Memory buffers"]
  M <--> A["Voice driver / Asterisk"]
```

## SPORT register configuration review (hardware reference Ch. 12)

- Program TCR1/TCR2 and RCR1/RCR2 for matched word size and compatible sampling edge; choose internal/external receive clock and sync based on actual wiring.
- If clock master, calculate RCLKDIV and RFSDIV; if clock slave, measure external clocks. In multichannel mode, receive clock/frame settings govern both directions.
- Configure MCMC1 active-window size/offset. Window size is 8 x (WSIZE + 1) words, up to 128; total frame length is dictated by the frame interval and word width, not by active-channel count alone.
- Configure MCMC2 frame delay (MFD), enable multichannel mode and select optional DMA packing.
- Use MTCS and MRCS bit masks to select active TX and RX slots. Program masks and DMA before enabling the port.
- Set up TX/RX service before enabling both directions; follow the device's multichannel enable/disable ordering and check SPORT status/errors.

The settings above describe the BF533 peripheral, not a recovered register dump.

## Example sizing: 16 narrowband channels (hypothetical)

At 8 kHz the frame period is 125 us. Payload rate per direction for N channels and w bits is N x w x 8,000 bit/s. But physical BCLK is determined by **total slots** x **slot width** x **frame rate**.

| Example | Active payload / direction | Physical frame | Bit clock |
| --- | ---: | --- | ---: |
| 16 x 8-bit companded | 1.024 Mbit/s | 16 x 8-bit slots | 1.024 MHz |
| 16 x 8-bit companded with spare slots | 1.024 Mbit/s | 32 x 8-bit slots | 2.048 MHz |
| 16 x 16-bit linear | 2.048 Mbit/s | 16 x 16-bit slots | 2.048 MHz |

This demonstrates arithmetic only; choose a device-supported clock and compatible timing. The actual number of FXS lines, sample format, bit clock and frame map remain unconfirmed.

## Packing and verification

Packed multichannel DMA transfers only the enabled channel words; unpacked mode allocates a memory word for every word in the active window. Thus a wire slot is not necessarily a byte in memory. The SPORT must be configured consistently with the DMA transfer width and software buffer representation.

Debug with clock/sync captures, known sample patterns, per-slot loopback checks, status counters and DMA buffer inspection. Test multiple active channels, slot boundaries, full duplex, and long-run synchronization. Check edge alignment before changing sample values.

Reference: [BF533 Hardware Reference rev. 3.6](https://www.analog.com/media/en/dsp-documentation/processor-manuals/adsp-bf533_hwr_rev3.6.pdf), Ch. 12, especially pp. 12-49 to 12-65; AN381 sections 2.2–2.3.
