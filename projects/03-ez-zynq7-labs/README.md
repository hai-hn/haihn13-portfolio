# EZ-ZYNQ7 — FPGA Research & Development Labs

[Board and expansion interfaces](../../development-boards/ez-zynq7/) · [Lab experiments](experiments.md) · [Portfolio](../../)

**Research question** — Can an ARM application change a video pattern without tearing the current frame? The proposed demonstration connects four skills in one experiment. RTL generates color bars, Vitis requests a new pattern, an Integrated Logic Analyzer (ILA) captures the transition, and a monitor shows the result through the HDMI connector.

[![EZ-ZYNQ7 main board and expansion daughter board](../../development-boards/ez-zynq7/images/ez-zynq7.jpg)](../../development-boards/ez-zynq7/)

**Status — lab plan.** The board is used for research and teaching. The experiments below describe intended work and acceptance criteria. This project currently contains documentation only. RTL, bitstreams, ILA captures and measured results are pending.

## Proposed demonstration

```mermaid
flowchart TD
    A["Cortex-A9 · Vitis application"] -->|AXI4-Lite| B["Pattern control registers"]
    B -->|Request and stable data| C["Clock crossing handshake"]
    C --> D["Pending pattern"]
    E["Pixel timing"] -->|Frame start| F["Active pattern register"]
    D --> F
    F --> G["Color bar generator"]
    E -->|Coordinates and video enable| G
    G --> H["Board-specific video output"]
    H --> I["HDMI display"]
    D -.-> J["ILA · pixel clock"]
    F -.-> J
    E -.-> J
```

Start with a generated pattern so the first display test has no DDR or DMA dependency. The processor writes a pattern ID. The pixel logic holds the request until the next frame boundary. A mid-frame write should leave every remaining pixel of the current frame unchanged.

## Lab roadmap

| Lab | Experiment | What to check |
|---|---|---|
| 01 | [Button, counter and PWM](experiments.md#lab-01) | One brightness step per press |
| 02 | [UART TX/RX](experiments.md#lab-02) | Byte order and framing errors |
| 03 | [Asynchronous FIFO](experiments.md#lab-03) | No lost or duplicated words across clocks |
| 04 | [Dual-clock RAM](experiments.md#lab-04) | Safe ownership transfer between ports |
| 05 | [Vivado ILA](experiments.md#lab-05) | Trigger and inspect a hardware event |
| 06 | [AXI4-Lite peripheral](experiments.md#lab-06) | Independent address and data handshakes |
| 07 | [HDMI color bars](experiments.md#lab-07) | Stable timing and correct bar boundaries |
| 08 | [DDR frame buffer and VDMA](experiments.md#lab-08) | Correct stride and frame swaps |
| 09 | [Vitis bare-metal control](experiments.md#lab-09) | Pattern changes only at frame start |
| 10 | [AXI DMA loopback](experiments.md#lab-10) | Exact payload and packet boundaries |

**Suggested demo path** — Start with Lab 01, add ILA in 05, then combine 06, 07 and 09. Labs 08 and 10 are independent extensions.

## Before programming the board

- Record the actual Zynq-7010 or Zynq-7020 part, main board revision and daughter board revision. Select the matching device and constraints.
- Verify the PL clock, pin assignments, signal polarity and bank voltages. Use a PL-connected button for Lab 01. The main board S2 and S3 are PS MIO buttons.
- Identify the video output circuitry before choosing a transmitter or serializer. The connector alone does not establish how the PL drives it.

## Recording results

For each run, record the source revision, board, tool versions, clock settings, stimulus, expected result and actual result. Keep simulation traces separate from hardware evidence. Publish only lab material cleared for public sharing.
