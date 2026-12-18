# Hi3520D NVR — High-speed design on a two-layer PCB

[Project index](../../#project-index)

I worked on the **two-layer high-speed PCB** for this Hi3520D network video recorder. The central layout challenge was fitting DDR, SATA and HDMI routing alongside power distribution while keeping return paths continuous. This case study covers that design trade-off and how I would coordinate a recording investigation across hardware, firmware and QA teams.

> **Confidentiality**  
> The detailed Hi3520D datasheet and NVR design documents are marked confidential and cannot be shared. This case study describes engineering decisions and team coordination at a high level. It excludes proprietary drawings, routing constraints, register settings, source code and internal test data.

## Why two layers matter

With only two copper layers, a routing decision on one side can disturb the return path for a signal on the other. For example, a power trace cut through a ground pour can force return current around a gap beneath a DDR trace. The DDR trace may look short in isolation.

My first review question is whether moving a component would remove the crossing. I would inspect both copper layers together, reserve space for DDR data groups and strobes, then check the reference copper along each high-speed pair before approving the layout.

| Design challenge | Review decision | Evidence to request |
|---|---|---|
| DDR routing near the processor | Reserve space for each data group and its strobe before routing less constrained signals. | Group-by-group timing review and repeatable memory tests before video bring-up |
| SATA and display routing | Review pair geometry, layer transitions and reference continuity together. Move a connector or reroute if the return path is interrupted. | Layout review followed by separate storage and display tests |
| Concurrent network, display and disk activity | Establish a recording-only baseline, then add preview and network load one at a time. | Time-aligned input counters, queue occupancy, write latency and playback checks |

## How I would lead a recording investigation

**Illustrative scenario.** Live preview looks smooth, but playback contains gaps. A smooth preview alone cannot establish that every frame reached the recording file. I would ask the team to locate the first missing timestamp before changing the board or increasing buffer sizes.

1. **Make the failure reproducible.** QA fixes the input stream, board revision, firmware build and storage device. The team agrees on one failing interval and a common time reference.
2. **Trace the same interval in parallel.** The network engineer checks packet loss and input timestamps. The firmware engineer traces queue depth and dropped frames. The storage engineer checks write latency and file integrity. Hardware checks supply stability and link errors under the same workload.
3. **Choose the next test from the evidence.** If the input is intact and a write stall precedes queue growth, repeat with a known-good drive while holding the stream constant. If timestamps are already missing at ingress, investigate upstream first. A larger buffer can hide a stall during a short test.
4. **Assign one owner and verify the fix.** Record the suspected cause, the one change under test and the expected observation. QA reruns the original workload and a combined recording and preview test. Compare the saved video timeline against the input and check for new errors on adjacent interfaces.

**Release decision.** I would keep the issue open if the symptom disappeared only after reducing the workload. The team should be able to explain why the change worked and reproduce the result under the original conditions.

The scenario illustrates a review method. It does not report a production incident or measured product performance.
