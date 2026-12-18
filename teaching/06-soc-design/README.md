# 06 — SoC Design

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [Vitis video control exercise](../../projects/03-ez-zynq7-labs/experiments.md#lab-09)

## How can software switch a video pattern without tearing a frame?

Partition the design between a Vitis application on the Arm processor and an AXI4-Lite peripheral in programmable logic. Distinguish a requested pattern from the active pixel-domain pattern.

## Suggested exercise

Write a new pattern halfway through a frame. Transfer the stable selection using a handshake and commit it at the next frame boundary. Test address and data arriving in either order on AXI4-Lite.

## What to submit

Submit a register map and a trace showing the pending request, frame start and active pattern. Verify that the current frame remains unchanged and the next frame starts with the requested color.
