# 03 — SystemVerilog

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [Recorded ChipLab example](../../projects/05-chiplab-ide/)

**Course book** · [SystemVerilog for Verification](SystemVerilog%20for%20Verification.pdf) (PDF, 500 pages)

## Can a test hit every state while missing a transition?

Open the ChipLab trace. Compare 0 → 1 → 2 with 0 → 2 → 1. Each sequence visits all three states, but only the second contains a direct 0 → 2 transition.

## Suggested exercise

Define separate bins for state values and for the six directed transitions between distinct states. Run each sequence independently, excluding reset samples. Predict the hits before opening the coverage report.

## What to submit

Submit a bin-by-bin comparison. Each isolated sequence hits three state values and two directed transitions. Explain any extra hit at a test boundary. Add a checker for illegal transitions using a separate design specification.
