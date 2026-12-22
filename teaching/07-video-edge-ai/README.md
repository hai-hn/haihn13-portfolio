# FPGA Video Processing and Edge AI Systems

[Teaching overview](../) · [Zynq SoC Architecture and Embedded Systems Design](../05-zynq-embedded/) · [Embedded Linux and FPGA Hardware Acceleration](../06-linux-acceleration/) · [Smart Camera project](../../projects/06-smart-camera/)

## Course description

An independent, hands-on course in embedded vision, FPGA video processing, multimedia systems and edge AI inference. Learners develop video pipelines from image sensors and camera interfaces through image signal processing, frame memory, hardware codecs, display and network output. They implement FPGA-accelerated image operators, prepare neural-network models for compatible accelerators and integrate real-time vision applications on Linux.

The course emphasizes the complete engineering path from a camera signal to a measurable, reproducible embedded vision system. Kria KV260 is the main edge-AI development platform, complemented by Zynq-7000 for fundamental RTL video and image-processing exercises.

**Target learners:** Students and engineers pursuing FPGA video design, embedded vision, SoC integration, multimedia and edge AI.  
**Prerequisites:** Digital design, RTL verification, Vivado, Zynq PS/PL integration, AXI interfaces, DMA, embedded Linux, C/C++ and basic Python. Introductory machine-learning concepts are included.  
**Tools and hardware:** Vivado, Vitis HLS, compatible Vitis AI and DPU software stacks, Linux V4L2, GStreamer, OpenCV, EZ-ZYNQ7, Kria KV260 and other supported development platforms.  
**Suggested duration:** 182 hours (57 hours of theory and 125 hours of practical work).

## Learning outcomes

- Analyze pixel formats, video timing, frame-memory bandwidth, pipeline latency and camera/display interface requirements.
- Configure and diagnose supported image sensors, CSI-2 receivers and Linux camera pipelines.
- Design and verify streaming RTL/HLS image-processing components and integrate them using AXI video interfaces and frame buffers.
- Integrate supported display and hardware video codec pipelines, including Linux multimedia applications and network streaming.
- Prepare, quantize, compile and validate compatible models for hardware-accelerated inference.
- Develop DPU runtime applications with correct tensor formats, quantization and preprocessing/postprocessing.
- Build end-to-end vision applications on compatible Kria KV260 platforms and isolate camera, inference, codec and display faults.
- Measure image quality, inference accuracy, frame rate, end-to-end latency and system stability against documented reference tests.

## Embedded vision system architecture

<p align="center">
  <img src="images/embedded-vision-architecture.svg" alt="Camera-to-inference and multimedia output architecture" width="650">
</p>

This is a conceptual data-flow diagram, not a board schematic. Camera capture, image signal processing, AI inference and video encoding are separate functions. Implementations can use external ISP, CPU, programmable logic or dedicated hardware blocks as supported by the chosen platform. The hardened VCU handles video compression/decompression on supported devices; the DPU executes compatible inference workloads. Neither replaces the other.

## Course syllabus

### Module 1 — Digital Video and Embedded Vision Architecture (8 hours)
- M1L1 — Camera-to-display and camera-to-inference system architecture
- M1L2 — Pixel, line, frame, resolution, frame rate and video timing
- M1L3 — RGB, YUV/YCbCr, Bayer, NV12 and packed/planar storage
- M1L4 — Color depth, chroma subsampling, stride, alignment and frame bandwidth
- M1L5 — Streaming versus frame-buffered processing; latency and throughput budgets
- M1L6 — Video pipeline partitioning across CPU, PL, codec and AI accelerator

### Module 2 — Image Sensors and Camera Interfaces (12 hours)
- M2L1 — CMOS sensors, exposure, gain, frame timing and rolling/global shutter concepts
- M2L2 — Sensor register programming through I2C, clock, reset and power sequencing
- M2L3 — MIPI CSI-2 packet structure, data types, virtual channels and frame boundaries
- M2L4 — MIPI D-PHY lane configuration, signaling and throughput concepts
- M2L5 — Parallel camera interfaces, USB UVC and network camera input
- M2L6 — Sensor-to-receiver compatibility: connector, pinout, voltage, lane mapping and Linux driver
- M2L7 — Camera initialization, test patterns and link troubleshooting

### Module 3 — Image Signal Processing and Pixel Formats (10 hours)
- M3L1 — Bayer raw images, demosaicing and pixel-order conventions
- M3L2 — Black-level correction, defective-pixel correction and noise reduction
- M3L3 — White balance, color correction, gamma and tone mapping
- M3L4 — RGB/YUV conversion, full/limited range and colorimetry
- M3L5 — Image scaling, cropping, interpolation and aspect ratio
- M3L6 — ISP partitioning: sensor, external ISP, PL or software
- M3L7 — Image-quality evaluation with reference images and controlled test patterns

### Module 4 — Real-Time FPGA Video Stream Architecture (12 hours)
- M4L1 — AXI4-Stream video semantics: SOF, EOL, valid/ready and pixels per clock
- M4L2 — Video timing generator and input/output timing adaptation
- M4L3 — Line buffers, window generation and BRAM/URAM resource planning
- M4L4 — AXI VDMA and frame-buffer read/write IP concepts
- M4L5 — Clock-domain crossing, FIFO sizing, frame synchronization and backpressure
- M4L6 — Video IP integration, register maps, clock/reset and interrupt connections
- M4L7 — SystemVerilog video-stream verification and ILA diagnosis

### Module 5 — FPGA Image Processing and Hardware Acceleration (12 hours)
- M5L1 — Point operations: grayscale, threshold, brightness and contrast
- M5L2 — Spatial filtering, convolution, Sobel and morphology
- M5L3 — Fixed-point arithmetic, accumulator width, saturation and rounding
- M5L4 — RTL versus HLS implementation of streaming image operators
- M5L5 — Pipelining, parallel pixels, line buffering and data reuse
- M5L6 — Test vectors, image-reference models, boundary handling and quality metrics
- M5L7 — Synthesis, implementation, timing, throughput and resource trade-offs

### Module 6 — Display and Video Output Interfaces (10 hours)
- M6L1 — Display timing, blanking, synchronization and pixel clock
- M6L2 — HDMI/DVI TMDS encoding concepts and device-specific PHY/transmitter choices
- M6L3 — DisplayPort link and display-controller concepts
- M6L4 — Video mixer, overlay, alpha blending and on-screen annotations
- M6L5 — Frame buffering, double buffering and tearing avoidance
- M6L6 — EDID, supported modes and output-pipeline troubleshooting
- M6L7 — Linux DRM/KMS display concepts and framebuffer integration

### Module 7 — Video Compression and Hardware Codecs (12 hours)
- M7L1 — Raw versus compressed video, bitrate and compression trade-offs
- M7L2 — H.264/AVC and H.265/HEVC: picture types, prediction, GOP and rate control
- M7L3 — Elementary streams, NAL units, containers and timestamps
- M7L4 — Hardened VCU encoder/decoder architecture on supported Zynq UltraScale+ MPSoCs
- M7L5 — Hardened VDU decoding on supported Versal devices; distinction from VCU
- M7L6 — Codec profiles, levels, accepted pixel formats and frame-memory requirements
- M7L7 — Codec firmware, drivers, buffers, interrupts and CPU coordination
- M7L8 — Encode/decode latency, quality, resource constraints and multistream planning

### Module 8 — Embedded Linux Camera and Multimedia Subsystem (12 hours)
- M8L1 — Linux media controller graph, V4L2 devices and subdevices
- M8L2 — Device-tree graph endpoints, sensor clocks, regulators and driver binding
- M8L3 — V4L2 enumeration, format negotiation, streaming I/O and buffer queues
- M8L4 — DMA-BUF sharing, ownership, synchronization and zero-copy eligibility
- M8L5 — Linux codec and display interfaces; platform-specific drivers and firmware
- M8L6 — ALSA, I2S audio capture/playback and audio/video synchronization concepts
- M8L7 — Media topology inspection, kernel logs and camera/codec troubleshooting

### Module 9 — GStreamer and Real-Time Multimedia Applications (12 hours)
- M9L1 — Elements, pads, bins, pipelines, caps and state transitions
- M9L2 — Camera/file sources, converters, queues, sinks and test patterns
- M9L3 — Hardware codec elements where supported, parsers, demuxers and muxers
- M9L4 — Appsrc/appsink and C/C++ or Python application integration
- M9L5 — RTP, RTSP and network streaming of authorized video sources
- M9L6 — Timestamps, clocks, audio/video synchronization and jitter buffering
- M9L7 — Multistream composition, queue policies, frame dropping and latency tuning
- M9L8 — Pipeline debugging, negotiated formats and reproducible performance measurement

### Module 10 — Machine Learning and Edge Inference Fundamentals (10 hours)
- M10L1 — Training versus inference, datasets, labels and evaluation splits
- M10L2 — Tensors, channels, feature maps and convolutional neural networks
- M10L3 — Classification, object detection and segmentation task differences
- M10L4 — Convolution, activation, pooling, normalization and tensor layouts
- M10L5 — Preprocessing, resizing, normalization and postprocessing
- M10L6 — Classification accuracy, precision, recall, IoU and detection mAP
- M10L7 — CPU, GPU, FPGA and dedicated AI accelerator trade-offs

### Module 11 — Model Preparation, Quantization and Compilation (12 hours)
- M11L1 — Model selection and reproducible pretrained model evaluation
- M11L2 — Export and interchange formats; supported operators and model shapes
- M11L3 — FP32 reference inference and representative calibration datasets
- M11L4 — INT8 quantization, scale, zero-point and numerical error
- M11L5 — Post-training quantization versus quantization-aware training
- M11L6 — Target-specific compilation, graph partitioning and unsupported operations
- M11L7 — DPU architecture/fingerprint compatibility and compiled model artifacts for applicable Vitis AI releases
- M11L8 — Quantized-model accuracy checks and deployment acceptance criteria

### Module 12 — DPU and Vitis AI Runtime Integration (12 hours)
- M12L1 — DPU compute architecture, parallelism, on-chip memory and DDR traffic
- M12L2 — DPU integration with compatible FPGA platform and Linux runtime
- M12L3 — Model graph, tensor dimensions, layout, data type and scaling information
- M12L4 — VART runner and XIR graph concepts for the applicable DPU software stack
- M12L5 — Input/output tensor allocation, execution and synchronization
- M12L6 — CPU preprocessing and postprocessing; accelerator execution boundaries
- M12L7 — Batching, asynchronous execution and concurrency where supported
- M12L8 — Runtime compatibility, diagnostics and controlled error handling

### Module 13 — Kria KV260 Vision AI Platform (12 hours)
- M13L1 — K26 SOM, carrier board, DDR, boot storage and cooling architecture
- M13L2 — Camera interface options, onboard ISP, USB, Ethernet and display interfaces
- M13L3 — Board revision, camera-module selection and supported system images
- M13L4 — Boot and Linux bring-up; application packages and platform firmware
- M13L5 — Inspecting and deploying supported vision acceleration applications
- M13L6 — Custom Vivado/Vitis platforms, overlays and hardware/software compatibility
- M13L7 — Mapping camera, ISP, video processing, codec and DPU dependencies
- M13L8 — Transition from starter kit to custom SOM carrier and product integration

### Module 14 — End-to-End Smart Camera and Edge AI Integration (12 hours)
- M14L1 — Camera acquisition, format conversion and frame ownership
- M14L2 — Choosing CPU versus RTL/HLS preprocessing and avoiding unnecessary copies
- M14L3 — Real-time model inference and output-coordinate mapping
- M14L4 — Overlay, display, encoded video and application metadata
- M14L5 — Pipeline scheduling, multithreading, bounded queues and frame timestamp tracking
- M14L6 — Local-only processing, authorized test sources and data minimization
- M14L7 — Fallback modes when camera, accelerator, display or network is unavailable

### Module 15 — Performance Profiling, Quality and Reliability (10 hours)
- M15L1 — Stage-level and end-to-end latency measurement
- M15L2 — Throughput, dropped frames, queue occupancy and memory bandwidth
- M15L3 — CPU/accelerator utilization, power and thermal considerations
- M15L4 — Video quality, model accuracy and pipeline correctness regression
- M15L5 — Frame size and model selection versus throughput, latency and quality
- M15L6 — Long-running stability, restart behavior and fault isolation
- M15L7 — Versioned platform, model, dataset, test conditions and benchmark reports

### Module 16 — Integrated Video and Edge AI Projects (14 hours)
- M16L1 — Define video use case, target hardware and measurable requirements
- M16L2 — Design capture, processing, inference and output architecture
- M16L3 — Implement and verify camera or file-based acquisition and video pipeline
- M16L4 — Integrate a supported model and accelerator or a justified CPU baseline
- M16L5 — Compare output quality, model accuracy, frame rate and measured latency
- M16L6 — Prepare reproducible build/deployment instructions and engineering report

## Suggested time allocation

| Module | Theory | Lab | Total |
|---|---:|---:|---:|
| 1. Digital Video and Embedded Vision Architecture | 3 h | 5 h | 8 h |
| 2. Image Sensors and Camera Interfaces | 4 h | 8 h | 12 h |
| 3. Image Signal Processing and Pixel Formats | 3 h | 7 h | 10 h |
| 4. Real-Time FPGA Video Stream Architecture | 4 h | 8 h | 12 h |
| 5. FPGA Image Processing and Hardware Acceleration | 4 h | 8 h | 12 h |
| 6. Display and Video Output Interfaces | 3 h | 7 h | 10 h |
| 7. Video Compression and Hardware Codecs | 4 h | 8 h | 12 h |
| 8. Embedded Linux Camera and Multimedia Subsystem | 4 h | 8 h | 12 h |
| 9. GStreamer and Real-Time Multimedia Applications | 4 h | 8 h | 12 h |
| 10. Machine Learning and Edge Inference Fundamentals | 4 h | 6 h | 10 h |
| 11. Model Preparation, Quantization and Compilation | 4 h | 8 h | 12 h |
| 12. DPU and Vitis AI Runtime Integration | 4 h | 8 h | 12 h |
| 13. Kria KV260 Vision AI Platform | 4 h | 8 h | 12 h |
| 14. End-to-End Smart Camera and Edge AI Integration | 3 h | 9 h | 12 h |
| 15. Performance Profiling, Quality and Reliability | 3 h | 7 h | 10 h |
| 16. Integrated Video and Edge AI Projects | 2 h | 12 h | 14 h |
| **Total** | **57 h** | **125 h** | **182 h** |

## Planned practical labs

The 40 planned exercises progress from video signal fundamentals to image processing, multimedia integration, model deployment and end-to-end edge AI validation. Lab designs and deliverables are independent proposals.

| Lab | Module | Exercise | Practical task |
|---|---:|---|---|
| L01 | M1 | Video format and bandwidth budget | Calculate stride-aware frame sizes and DDR traffic for RGB and NV12; distinguish payload from link and memory overhead. |
| L02 | M2 | Camera register and interface study | Review a compatible sensor datasheet and board schematic; identify clock, reset, I2C, data lanes and required driver. |
| L03 | M2 | Camera bring-up | Acquire a test pattern or still frame from a supported camera or use a controlled file source; document startup diagnostics. |
| L04 | M2 | CSI-2 receiver verification | Use simulation or supported capture diagnostics to inspect framing, pixel data type and controlled error cases. |
| L05 | M3 | Bayer and color conversion | Demosaic a reference image; compare RGB/YUV conversion and verify channel ordering and range. |
| L06 | M3 | ISP and scaling experiment | Apply white balance, crop and resize operations; compare output with a software reference. |
| L07 | M4 | AXI video stream verification | Generate synthetic frames in a SystemVerilog testbench and check SOF/EOL, backpressure and reset. |
| L08 | M4 | Line-buffer processing | Implement a streaming window or line buffer with edge handling and verify output pixels. |
| L09 | M4 | Frame-buffer integration | Build a supported video buffer or simulated memory path; check stride, frame ownership and interrupts. |
| L10 | M5 | RTL image filter | Implement grayscale or threshold processing and compare complete frame output against golden data. |
| L11 | M5 | HLS spatial filter | Build a Sobel or convolution component; compare synthesis reports before and after pipelining. |
| L12 | M5 | Image pipeline implementation | Connect two operators; verify numerical accuracy, timing, throughput and resource use. |
| L13 | M6 | Display timing and test pattern | Generate a video test pattern for a compatible HDMI/display pipeline or verify timing in simulation. |
| L14 | M6 | Overlay and buffering | Compose a rectangle or text-like test overlay; evaluate synchronization and tearing prevention. |
| L15 | M7 | Codec bitstream inspection | Inspect a permitted H.264/H.265 sample; identify frame types, resolution, rate and timestamps. |
| L16 | M7 | Hardware codec decode | Decode a sample on a supported VCU/VDU platform or compare with a software fallback; check output format. |
| L17 | M7 | Encode and quality measurement | Encode reference video with supported settings; compare file size, latency and a suitable quality metric. |
| L18 | M8 | V4L2 topology and capture | Inspect media entities and negotiated formats; capture and validate a frame with a supported driver. |
| L19 | M8 | DMA-BUF and buffer ownership | Compare supported buffer-sharing and copy paths; verify frame correctness and ownership. |
| L20 | M8 | Audio/video synchronization study | Capture or replay a permitted test signal and assess timestamps and audio/video drift where supported. |
| L21 | M9 | GStreamer camera-to-display | Build a capture or test-source pipeline and inspect caps, queues and frame rate. |
| L22 | M9 | GStreamer codec and file pipeline | Construct decode and encode/file pipelines; compare negotiated formats and throughput. |
| L23 | M9 | Network video streaming | Send a permitted test stream over an isolated local network; measure end-to-end latency and loss. |
| L24 | M10 | CPU inference baseline | Evaluate a licensed model on a documented test dataset; record preprocessing, metrics and latency. |
| L25 | M10 | Detection postprocessing | Implement coordinate decoding and non-maximum suppression for a compatible detector; verify known outputs. |
| L26 | M11 | Model quantization | Prepare representative calibration data, quantize a supported model and compare with the FP32 reference. |
| L27 | M11 | Target model compilation | Compile for a compatible target; inspect graph partitions, unsupported operations and model compatibility. |
| L28 | M11 | Quantization acceptance test | Evaluate a held-out dataset and document quality changes and deployment criteria. |
| L29 | M12 | DPU runner application | Run a compiled model on a supported DPU platform; validate input tensor layout and output values. |
| L30 | M12 | Tensor preprocessing and postprocessing | Reproduce reference resizing, normalization, scale and decoding; compare predictions. |
| L31 | M12 | Runtime concurrency and profiling | Compare sequential and supported asynchronous inference; measure preprocessing, execution and postprocessing separately. |
| L32 | M13 | KV260 platform bring-up | Boot a compatible image, inspect carrier revision, interfaces, firmware and available acceleration applications. |
| L33 | M13 | Kria vision application inspection | Run a compatible vision application on an authorized video source; trace its capture, processing and inference stages. |
| L34 | M13 | Platform customization study | Inspect or build a supported platform/overlay; document required clock, memory, driver and model compatibility. |
| L35 | M14 | Smart camera inference pipeline | Combine camera or file acquisition, inference and output overlay; verify predicted coordinates against reference frames. |
| L36 | M14 | Accelerated preprocessing integration | Compare a CPU image operation with a compatible PL implementation and quantify total system cost. |
| L37 | M14 | Display and encoded output | Connect supported display and/or encode output, validate timestamps and monitor dropped frames. |
| L38 | M15 | End-to-end benchmark | Measure per-stage latency, FPS, memory traffic where observable and CPU/accelerator load with documented settings. |
| L39 | M15 | Quality and stability regression | Run a repeatable image/model test suite and extended pipeline test; record failures, drops and restart behavior. |
| L40 | M16 | Integrated vision AI capstone | Deliver a working or clearly identified simulation-based vision application with correctness, performance and reproducibility evidence. |

## Embedded vision development flow

<p align="center">
  <img src="images/video-edge-ai-development-flow.svg" alt="Video platform, AI model preparation and integrated vision system development flow" width="650">
</p>

Validate the video path and model independently before integrating inference. Use a matched platform, Linux image, runtime and compiled model; establish a CPU reference and measure end-to-end application latency rather than reporting accelerator execution time alone.

## Hardware platforms

| Platform | Intended use |
|---|---|
| EZ-ZYNQ7 (Zynq-7010/7020) | Basic video timing, test patterns, compatible HDMI output, RTL/HLS pixel processing, AXI and frame-buffer exercises within device resources. |
| Kria KV260 Vision AI Starter Kit (K26 SOM) | Supported camera and ISP pipelines, Linux multimedia, VCU and compatible DPU-based edge inference applications. |
| Other supported Zynq UltraScale+ MPSoC boards | VCU experiments on codec-enabled devices and compatible custom video platforms. |
| Supported Versal platform | VDU or other device-specific acceleration experiments when compatible hardware and software are available; otherwise architectural study. |
| Linux host, RTL simulation or recorded test frames | Reference image processing, model evaluation, GStreamer experiments and verification without target camera or accelerator hardware. |

Check the carrier revision, connector/pinout, camera sensor driver and image compatibility before connecting hardware. A physically compatible camera connector does not guarantee a supported sensor. Hardware codec, display and acceleration features depend on the device, platform configuration, drivers and runtime. Vitis AI model formats and deployment flows are release- and target-dependent; the DPU/XIR/VART exercises use compatible DPU-based releases rather than assuming newer accelerator runtimes are interchangeable. Simulated and CPU-only experiments must be labeled separately from hardware measurements.

## Project directions

- **FPGA video test-pattern generator:** Implement timing, color bars and supported HDMI output, with simulation and timing evidence.
- **Real-time FPGA image-processing pipeline:** Capture or replay frames, apply grayscale, threshold, convolution or edge filtering, and verify pixel-level accuracy.
- **Embedded Linux multimedia pipeline:** Capture, decode, display, record or stream an authorized test video using compatible Linux drivers and hardware codecs; evaluate synchronization and latency.
- **Kria KV260 smart camera:** Integrate a supported camera or recorded input, AI inference and visual overlay; report frame rate, prediction quality and end-to-end processing time.
- **Industrial visual inspection demonstrator:** Detect or classify sample product defects using a permitted dataset, with confidence thresholds and documented model limitations.
- **Video analytics and edge acceleration study:** Compare CPU-only and hardware-accelerated processing using a fixed input, model and output-quality criteria.

## Final project deliverables

- System architecture, camera/input selection, video formats, stream interfaces, frame-buffer and bandwidth calculations.
- RTL/HLS source where applicable, software reference, simulation results, hardware interface and timing reports.
- Linux platform and multimedia configuration, application source and deployable artifacts.
- Model provenance and applicable licensing, dataset description, quantization/compilation settings and runtime compatibility.
- Functional validation, output-image comparison, inference-quality metrics and measured frame rate/latency.
- Reproducible build/deployment instructions, version manifest, fault-handling tests, benchmark methodology and technical report.

## Technical references

- [Kria KV260 Vision AI Starter Kit User Guide (UG1089)](https://docs.amd.com/r/en-US/ug1089-kv260-starter-kit/Vitis-Platforms)
- [Kria KV260 Vision AI Starter Kit Data Sheet (DS986)](https://docs.amd.com/r/en-US/ds986-kv260-starter-kit/Product-Details)
- [AMD VCU Product Guide (PG252)](https://docs.amd.com/r/2025.1-English/pg252-vcu/Overview?contentId=Fd1EQoqJMiqMQzitMmtt2Q)
- [AMD Vitis AI User Guide (UG1414)](https://docs.amd.com/r/en-US/ug1414-vitis-ai/Compiling-for-DPU)
- [Linux media userspace API](https://docs.kernel.org/userspace-api/media/index.html)
- [GStreamer documentation](https://gstreamer.freedesktop.org/documentation/)
- [OpenCV documentation](https://docs.opencv.org/)

## Course status

**Syllabus drafted.** The 16 modules, 115 lessons, 40 planned labs and project directions form a proposed curriculum. Practical materials will be implemented and validated progressively.

[Back to teaching portfolio](../)
