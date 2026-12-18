# 02 — Verilog HDL

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [UART lab](../../projects/03-ez-zynq7-labs/experiments.md#lab-02)

## How can a UART transmit a byte without losing the next request?

Design an 8N1 transmitter with idle, start, data and stop states. Latch the byte only when ready and valid are both high. Use a baud enable within one clock domain.

## Suggested exercise

Send 0x55 and 0x00 back to back. Change the input byte while busy and hold the next request until accepted. Check that the first frame remains unchanged.

## What to submit

Submit RTL, a state diagram and a waveform showing one low start bit, eight data bits least significant bit first and one high stop bit per accepted byte.
