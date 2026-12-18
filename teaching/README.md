# Teaching — Digital design, verification and embedded systems

[Portfolio](../) · [Student project reviews](11-student-projects/) · [ChipLab IDE](../projects/05-chiplab-ide/) · [EZ-ZYNQ7 labs](../projects/03-ez-zynq7-labs/)

I ask students to predict a result before running a test, then explain any difference between the prediction and the trace. A UART waveform, a coverage bin or a boot log gives the class a concrete place to start the discussion.

## A classroom example

**Can a coverage report show 100% while a transition is still missing?** In the [ChipLab demonstration](../projects/05-chiplab-ide/), the first sequence visits states 0, 1 and 2. The second visits the same values in a different order. Ask students to find the first direct transition from 0 to 2 and decide which coverage bin would detect it.

[![ChipLab waveform showing two different orders of the same three state values](../projects/05-chiplab-ide/images/wave.png)](03-systemverilog/)

The waveform comes from a recorded demonstration. The modules below are suggested teaching exercises and assessment criteria. They do not imply that every lab has been delivered or tested on hardware.

## Teaching modules

| Topic | Lab question or resource |
|---|---|
| [01 · Digital Electronics](01-digital-electronics/) | How can one button press produce several counts? |
| [02 · Verilog HDL](02-verilog-hdl/Verilog%20Books/) | Verilog reference books and quick reference (PDF) |
| [03 · SystemVerilog](03-systemverilog/) | Can a test hit every state while missing a transition? |
| [04 · UVM Verification](04-uvm-verification/) | How do we reuse a UART test across implementations? |
| [05 · FPGA Design](05-fpga-design/) | Why can a pulse disappear between clock domains? |
| [06 · SoC Design](06-soc-design/) | How can software switch a video pattern without tearing a frame? |
| [07 · STM32 Embedded Systems](07-stm32-embedded/) | What happens to periodic sampling when UART output slows down? |
| [08 · Embedded Linux](08-embedded-linux/) | Where did the boot process stop? |
| [09 · Internet of Things](09-iot/) | How should a device report a missing sensor reading? |
| [10 · Edge AI](10-edge-ai/) | Which stage limits a smart camera when more faces enter the frame? |
| [11 · Student projects](11-student-projects/) | Can another team member reproduce the demonstration? |

## Suggested learning paths

- **RTL and verification** — Design a UART in Verilog, study coverage in SystemVerilog and build a reusable UVM scoreboard.
- **FPGA and SoC integration** — Investigate a missed pulse in Vivado, then apply the clock-crossing lesson to a Vitis-controlled video pattern.
- **Embedded systems and Edge AI** — Trace a sample from an interrupt to a receiver, diagnose a Linux boot failure and estimate video memory traffic on the KV260.

## Lab submission format

Record the design revision and tool settings. State the prediction, provide the smallest trace that tests it, and explain the result. For a failed test, include the first observed mismatch and a repeatable retest.
