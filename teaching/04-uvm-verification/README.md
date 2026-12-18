# 04 — UVM Verification

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [SystemVerilog simulation example](../../projects/05-chiplab-ide/)

## How do we reuse a UART test across implementations?

Start with the UART transmitter from [Verilog HDL](../02-verilog-hdl/). Separate stimulus generation from observation. Use an input monitor to publish accepted bytes and a serial monitor to reconstruct transmitted frames.

## Suggested exercise

Connect the monitors to a scoreboard through analysis ports. Queue each accepted byte and compare it with the next decoded frame. Exercise back-to-back requests, idle gaps and reset during a frame. Define how reset cancels pending transactions.

## What to submit

Submit a component diagram and one passing and one deliberately failing trace. Inject a bit error and identify the first mismatched transaction. Check for leftover expected bytes at end of test.
