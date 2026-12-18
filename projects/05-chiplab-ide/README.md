# ChipLab IDE — Browser-based FPGA development and EDA automation

[Project index](../../#project-index) · [Simulation walkthrough](#simulation-walkthrough) · [Python and Vivado Tcl](#python-and-vivado-tcl)

I developed ChipLab IDE so students can work through an FPGA lab in a browser while a shared server runs the design tools. The example below follows a SystemVerilog testbench from the editor to a waveform and asks a verification question. **Can two tests visit the same states but exercise different transitions?**

![ChipLab IDE Explorer and SystemVerilog editor showing transition_coverage_tb](images/editor.png)

## System architecture

```mermaid
flowchart TD
    A["Student browser"] --> B["ChipLab Web IDE"]
    B <-->|Source files| C["Student workspace"]
    B -->|Run request| D["Job API"]
    D --> E["Compute backend"]
    E --> F["Vivado tools"]
    F --> G["Run log and VCD"]
    G --> H["Results viewer"]
    H --> A
```

The web application manages assignments and workspaces. The compute backend handles tool execution. Keeping the job lifecycle separate from saved results lets students revisit a waveform after a run has finished.

## Simulation walkthrough

The screenshots are cropped from a 95-second ChipLab session. The editor shows a testbench named `transition_coverage_tb` with a two-bit state signal and a covergroup sampled on the rising clock edge.

### 1. Read the simulator output

<img src="images/log.png" width="360" alt="Simulator output with state samples and the first coverage result">

The first sequence visits 0, 1 and 2. The log reports **100%** before the second case begins. That percentage describes the coverage metric printed by this testbench. It cannot establish that every transition was exercised.

### 2. Inspect the signal order in Surfer

![Surfer waveform of clk and state showing two different state sequences](images/wave.png)

| Clock samples in the trace | State sequence | Transitions within the sequence |
|---|---|---|
| 15, 25 and 35 ns | 0 → 1 → 2 | 0 → 1 and 1 → 2 |
| 55, 65 and 75 ns | 0 → 2 → 1 | 0 → 2 and 2 → 1 |

Both sequences visit all three values. Only the second exercises the direct transition from 0 to 2. A useful follow-up exercise is to add explicit transition bins, predict which bins each case will hit, then compare the report with the waveform.

## Python and Vivado Tcl

```mermaid
flowchart LR
    A["Python job runner"] -->|Run settings| B["Vivado Tcl flow"]
    B --> C["Simulation"]
    C --> D["Text output"]
    C --> E["VCD waveform"]
```

Python coordinates the job and launches Vivado. Tcl controls the simulation run. The recorded console shows `run 1000ns`. Students can compare the resulting text log with the clock and state signals in the waveform viewer.

**Scope of the demonstration.** The recording shows the editor, simulation output and waveform inspection. Synthesis, bitstream generation and remote board programming are outside this demonstration.

## AI-assisted development

I use OpenAI Codex to assist with writing code during platform development. I define the engineering requirements and retain responsibility for design decisions, review and validation. The simulation results shown here come from the EDA tool flow.

## Public scope

This case study shares selected screenshots and a functional architecture. The application source, deployment configuration and original recording remain private.
