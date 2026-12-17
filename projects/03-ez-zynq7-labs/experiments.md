# EZ-ZYNQ7 experiment guide

[Project overview](README.md) · [Board reference](../../development-boards/ez-zynq7/)

These are proposed experiments. Each check describes a pass condition for a future run.

## Lab 01

**RTL — button to PWM.** Synchronize and debounce a daughter-board button. Use a one-cycle press event to advance a duty-cycle register. Compare it against a free-running counter to drive an LED. Apply contact bounce and a long press in simulation. Expect one step per press and no extra step on release. Save the waveform for comparison with Lab 05.

## Lab 02

**UART loopback.** Derive a baud enable from the verified PL clock. Send 0x00, 0x55, 0xAA and 0xFF using 8 data bits, no parity and one stop bit. Compare received bytes with the transmitted sequence. Force a low stop bit in simulation and check the framing error indication.

## Lab 03

**Asynchronous FIFO.** Drive unrelated write and read clocks with randomized pauses. Track only accepted writes and reads in a scoreboard. Fill, drain and wrap the FIFO repeatedly. Check ordering, overflow protection and empty reads. Review the CDC report separately from the simulation.

## Lab 04

**Dual-clock RAM.** Write a counter sequence through port A. Hand the completed block to port B using a synchronized request and acknowledgment. Read it back over UART. Prevent the writer from reusing the block until acknowledgment. Compare every word, including the first and last addresses.

## Lab 05

**Vivado ILA.** Clock the ILA from the domain under observation. Start with the synchronized button, debounced level, press event, duty register and PWM output. Trigger on the press event with pre-trigger samples. Capture one long press and count duty changes. For the video demo use a pixel-clock ILA and the probes in Lab 09.

## Lab 06

**AXI4-Lite custom IP.** Use this proposed register contract for Labs 06 and 09.

| Byte offset | Register | Access | Meaning |
|---|---|---|---|
| 0x00 | PATTERN | RW | Bits 1–0 select bars, solid red, solid green or solid blue |
| 0x04 | APPLY | WO | Write bit 0 to snapshot PATTERN when idle |
| 0x08 | STATUS | RO | Bit 0 busy, bits 9–8 last acknowledged pattern |

Accept the write address and data in either order. Honor byte strobes and hold responses until accepted. Ignore APPLY while busy. Keep the snapshot stable until the pixel domain acknowledges the frame change. Transfer the command and acknowledgment using a CDC handshake. Test delayed address, delayed data, stalled responses and a second APPLY while busy.

## Lab 07

**HDMI color bars.** Begin with a proposed 640 × 480 active image and eight vertical bars. Choose a complete timing mode supported by the display and output circuit. Simulate at least two frames. Count 480 active lines and eight 80-pixel bands per active line. Verify blanking and sync against the selected mode. On the board, compare a display photograph with an ILA capture of the pixel counters and video enable.

## Lab 08

**DDR frame buffer.** After the video output is stable, replace the generated pixel source with AXI VDMA memory-to-stream and a compatible video output stage. For packed RGB888 at 640 pixels, each active line contains 1,920 bytes. Set stride to the actual allocated row pitch. Draw a border and alternating row markers. Check the right and bottom edges, then swap two buffers at frame boundaries and monitor underflow.

## Lab 09

**Vitis bare-metal demonstration.** Export the matching Vivado hardware platform and use its assigned AXI base address. Start with bars. Write PATTERN = 1 and pulse APPLY during active video. Poll STATUS with a timeout until busy clears and the acknowledged ID is 1.

| Pixel-domain probe | Expected observation |
|---|---|
| pending_valid | A request is waiting before the next frame |
| frame_start | One pulse at the chosen frame boundary |
| active_pattern | Changes from 0 to 1 only at that boundary |
| video_enable and pixel coordinates | First active pixel of the new frame uses the new color |

Trigger on the active pattern change. Retain enough pre-trigger samples to show the pending request or use a separate capture for request arrival. Check that the pattern stays constant throughout each active frame in simulation. Record the UART log, ILA trace and display result together.

## Lab 10

**AXI DMA loopback.** Connect MM2S to S2MM through an AXI4-Stream FIFO. Use separate aligned buffers and apply cache maintenance appropriate to the memory path. Arm receive before starting transmit. Test several supported lengths, compare every byte and inspect TLAST on the final accepted beat. Include a stalled receiver and verify that valid data remains stable until accepted.
