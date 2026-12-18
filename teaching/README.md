# Teaching — Verilog HDL and SystemVerilog

[Portfolio](../) · [ChipLab IDE](../projects/05-chiplab-ide/)

| Course | Materials |
|---|---|
| [02 · Verilog HDL](02-verilog-hdl/) | [Verilog Books](02-verilog-hdl/Verilog%20Books/) — three textbooks and a quick reference |
| [03 · SystemVerilog](03-systemverilog/) | [SystemVerilog for Verification](03-systemverilog/SystemVerilog%20for%20Verification.pdf) and a functional coverage exercise |

## A classroom example

**Can a coverage report show 100% while a transition is still missing?** In the [ChipLab demonstration](../projects/05-chiplab-ide/), the first sequence visits states 0, 1 and 2. The second visits the same values in a different order. Ask students to find the first direct transition from 0 to 2 and decide which coverage bin would detect it.

[![ChipLab waveform showing two different orders of the same three state values](../projects/05-chiplab-ide/images/wave.png)](03-systemverilog/)
