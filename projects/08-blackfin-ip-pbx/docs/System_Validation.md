# System Bring-up and Validation Plan

The checks below are **suggested verification activities**, not a claim that the original project passed them.

| Area | Test | Pass criterion / evidence |
| --- | --- | --- |
| Power/reset | Confirm rails, clocks, resets | Stable boot and clock measurements |
| SLIC control | Read/write identified registers and report line events | Repeatable register transactions |
| SPORT | Verify PCM bit clock, frame sync and TX/RX | Waveform capture matches documented format |
| Slot mapping | Inject recognizable signal into each active channel | No channel swap or cross-talk |
| DMA | Exercise full-duplex buffer flow | No underrun/overrun at target duration/load |
| OS | Boot uClinux; exercise device access | Boot logs, driver diagnostic output |
| Voice path | Local FXS-to-network and network-to-FXS media | Two-way audio and stable call teardown |
| Long-run | Repeated calls, ring/hook transitions, sustained traffic | Error counters and stability logs |
| Load | Concurrent channels with instrumentation | Documented CPU, memory, and latency measurements |

## Debug workflow
1. Verify physical clocks, polarity, and expected time slots first.
2. Validate the control plane separately from the streaming data plane.
3. Inject known PCM patterns and verify DMA memory content.
4. Observe DMA/IRQ counters, buffer occupancy, and sample alignment.
5. Integrate higher-layer software only after a stable hardware path.
6. Record observed outcomes and known limitations rather than extrapolating.

## Interview discussion
- Differentiate simulation, electrical/board bring-up, driver testing, and end-to-end validation.
- Explain how you isolate an intermittent audio defect to clocking, SPORT formatting, DMA buffer flow, OS scheduling, or RTP jitter.

## Verification extension: digital audio and SIP load

Use a staged test matrix: first digital loopback with known slot patterns; then one-channel full-duplex calls; then multiple simultaneous channels and prolonged traffic. Associate each test with the board revision, firmware version, programmed clock/slot map, test duration and error counters.

The reviewed IMS Bench SIPp reference describes scenario-driven traffic setup and performance reporting. SIPp can be used for repeatable signaling tests: call attempts, successful establishment, teardown, failure rate and response time. Separate signaling load from RTP/voice quality validation; test media independently using an audio/RTP endpoint and instrumented device. A successful SIP dialog does not prove continuous two-way PCM transfer.

Report offered load and achieved load separately; distinguish planned targets from actual observations. No benchmark, MOS, maximum calls or measured latency can be derived from a reference document alone.
