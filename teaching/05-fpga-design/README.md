# 05 — FPGA Design

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [EZ-ZYNQ7 ILA exercise](../../projects/03-ez-zynq7-labs/experiments.md#lab-05)

## Why can a pulse disappear between clock domains?

Generate a one-cycle pulse at 20 MHz and sample it at 10 MHz. Sweep the relative phase. A 50 ns pulse can fall entirely between two destination edges.

## Suggested exercise

Compare direct sampling in simulation with a request and acknowledgment handshake. Hold each request until acknowledged. Use an ILA clocked by each domain to inspect its local events. Review CDC paths separately in Vivado.

## What to submit

Show one missed pulse in simulation and compare accepted and delivered event counts after the handshake drains. Explain why successful simulation cannot establish metastability safety.
