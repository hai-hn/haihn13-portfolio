# HiSilicon Hi3520D

## Experience

Video and camera system engineering. The board below is a vendor reference design.

## Reference platform

[Hi3520DDMEB Rev. B](../../../../development-boards/hi3520d/) documents the vendor demo board for a multi-channel digital video recorder.

## Related engineering work

[Hi3520D NVR case study](../../../../projects/04-hi3520d-nvr/) · [NVR PCB design](../../../../pcb-design/hi3520d-nvr/)

## Technical focus

The Cortex-A9 configures the capture and encoding hardware. The two BT.656 inputs accept digital video from an external decoder. The [video path diagram](../../../../development-boards/hi3520d/images/video-path.svg) traces the separate display and recording paths.

[Board interfaces and schematic guide](../../../../development-boards/hi3520d/#schematic-guide)

## Integration considerations

- Treat the processor, video acquisition path, codec, external DDR and display/recording paths as separate functional subsystems.
- Estimate the frame-buffer bandwidth from the pixel format, stride, resolution and frame rate; distinguish raw video traffic from the compressed output rate.
- Inspect the board video path and schematic before asserting exact chip interfaces or device capabilities.
- Correlate recording gaps with input continuity, buffer state, storage throughput and software logs; avoid attributing a symptom to a single cause without evidence.

A separate chip-level block diagram is not published here because an exact, publishable silicon reference has not been independently verified.
