# Smart Camera — Face enrollment and recognition on Kria KV260

[Project index](../../#project-index) · [KV260 board and hardware architecture](../../development-boards/kria-kv260/)

<img align="left" width="270" hspace="16" src="../../development-boards/kria-kv260/images/kv260.jpg" alt="AMD Kria KV260 Vision AI Starter Kit">

I integrated Yocto-based Linux on the Arm Cortex-A53 cores with a Deep Learning Processing Unit (DPU) in the programmable logic of the Kria KV260. My Smart Camera design uses this platform to answer two questions. Where is each face in a video frame, and does it match an enrolled person?

<br clear="all">

[Video pipeline](#video-pipeline) · [Software stack](#software-stack) · [Face recognition](#from-a-camera-frame-to-an-identity) · [Integration checks](#integration-checks)

**Scope.** The five figures below show the [AMD/Xilinx KV260 AIBox-ReID reference design](https://xilinx.github.io/kria-apps-docs/kv260/2022.1/build/html/docs/aibox-reid/docs/introduction_aib.html). It associates pedestrians across video streams using appearance features. My proposed adaptation uses face crops, a face embedding model and an enrolled gallery. The reference stream count and resolutions describe the example architecture. Model deployment, accuracy and throughput for the face application remain to be verified.

## Video pipeline

[![Network cameras feeding the KV260 decoder, detector, pedestrian ReID and display](images/overview.webp)](images/overview.webp)

*Figure 1. AIBox-ReID system overview.* Ethernet carries compressed video from IP cameras. The Video Codec Unit (VCU) decodes frames. The detector locates pedestrians, then a second inference stage extracts features from each detected region. Matching and prediction associate observations before the video mixer composes the output for display.

### Control and memory traffic

[![Capture, four-stream VCU decode, acceleration and output sharing DDR video buffers](images/memory.webp)](images/memory.webp)

*Figure 2. Shared DDR video buffers.* Follow the blue control path separately from the green memory transfers. The application processor configures processing blocks through control registers. The AXI memory-mapped interfaces carry bulk data. Capture writes compressed input, decode reads it and writes reconstructed frames, and subsequent stages read buffers for inference and display.

The reference accepts a file or four network streams. For the face application, I would begin with a repeatable recording and one live stream. Before adding more cameras, I would measure buffer wait time and dropped frames alongside DPU execution time.

### From compressed packets to the monitor

[![RTSP and local storage paths through VCU decode, DDR, preprocessing, DPU, ROI selection and display](images/pipeline.webp)](images/pipeline.webp)

*Figure 3. Video and metadata paths.* The network example shows four 1080p H.264 streams and an NV12 buffer labelled 3840 × 2160. A local file provides an alternative input. The following steps explain how to read the diagram.

1. **Decode.** The network path extracts compressed video from RTP packets. The VCU reconstructs frames in DDR.
2. **Prepare input.** Convert pixel format, resize and scale or quantize pixels to match the detector tensor. Preserve the scale and padding used in this transformation.
3. **Recover regions.** Decode the detector output and map bounding boxes back to the original frame. Carry the stream ID, frame timestamp and region ID with each detection.
4. **Display.** Associate each overlay with its source frame. The reference routes video through DP Tx and the carrier card splitter to DisplayPort or HDMI.

## Software stack

[![AIBox-ReID software stack from GStreamer through Linux drivers to KV260 hardware](images/software.webp)](images/software.webp)

*Figure 4. Reference software stack.* Each column follows one service from the application down to hardware. The Python and Jupyter interfaces shown here belong to the reference example. The face application design uses C++.

| Function | User space in the reference | Linux driver and hardware |
|---|---|---|
| Network input | GStreamer RTSP and TCP/IP | macb and Ethernet |
| Video decoding | gst-omx plugin | al5d and VCU |
| AI acceleration | VVAS, Vitis AI Library and XRT | ZOCL, preprocessing logic and DPU |
| Display | kmssink | DRM/KMS, DP controller and carrier splitter |

These names describe the illustrated software release. Check the installed Yocto image and accelerator overlay before choosing plugins and runtime versions.

## Two-stage inference

[![NV12 frame and bounding boxes feeding per-person preprocessing, ReID inference and matching](images/inference.webp)](images/inference.webp)

*Figure 5. Detection followed by per-region feature extraction.* The upper path preserves access to the original frame. The detector supplies coordinates. Together they let the second stage crop from the original image instead of enlarging a small detector input. The two DPU labels represent inference stages and do not establish the number of physical DPU cores.

For face recognition, replace pedestrian detection with face detection and the ReID feature extractor with a face embedding network. A frame with three valid faces yields three crops for the second stage. A frame with no faces skips that stage. This makes face count a useful variable when profiling latency.

## From a camera frame to an identity

Face detection answers *where is the face?* Recognition asks *does this face match an enrolled person?* The two operations meet at a face crop. A second network converts that crop into an embedding, a vector that the application can compare with enrolled templates.

```mermaid
flowchart TD
    A["Camera frame"] --> B["Arm · prepare detector input"]
    B --> C["DPU · face detection"]
    C --> D["Arm · decode boxes and select face"]
    D --> E["Arm · crop, align and normalize"]
    E --> F["DPU · extract face embedding"]
    F --> G["Arm · normalize vector"]
    G -->|Enrollment| H["Save approved template with ID"]
    H --> I["Local template gallery"]
    G -->|Recognition| J["Compare with enrolled templates"]
    I --> J
    J --> K["Matched ID or Unknown"]
```

## Two operating modes

| Step | Enrollment | Recognition |
|---|---|---|
| Capture | Start an explicit enrollment session with a consenting participant. Require one clear face. | Detect faces in the live frame. If none are present, return no detections. |
| Extract | Apply the same crop, alignment and input scaling used for recognition. | Process each valid crop independently and keep its bounding box attached to the result. |
| Decide | Review the sample before associating its embedding and model version with an ID. | Compare normalized embeddings using cosine similarity. Return **Unknown** if the gallery is empty or the best score falls below the calibrated threshold. |

A detection score estimates whether a region contains a face. It does not establish identity. The application needs a separate matching threshold, calibrated with both matching and non-matching pairs from a held-out evaluation set.

## Hardware and software partition

| Component | Responsibility |
|---|---|
| Arm Cortex-A53 · Yocto Linux · C++ | Capture frames, prepare tensors, decode detections, manage enrollment and compare embeddings |
| Programmable logic · DPU | Accelerate supported operations in the detector and embedding networks |
| Vitis AI and VART | Target the loaded accelerator configuration and submit inference jobs from the application |
| DDR4 | Hold frame buffers and model tensors while preserving the association between each frame, face crop and result |

## Integration checks

- **Coordinate mapping.** Draw the detector box back on the original frame after undoing resize and padding. Inspect the crop before investigating a poor match.
- **Model consistency.** Run the same approved test image through the reference and accelerated paths. Check channel order, input scaling and output dequantization. Re-enroll or migrate templates when the embedding model changes.
- **Recognition quality.** Use separate capture sessions for enrollment and testing. Include unenrolled participants and report false accepts and false rejects at the selected threshold.
- **End-to-end latency.** Timestamp capture, detection, crop preparation, embedding and matching separately. Compare one-face and multiple-face scenes because each additional face adds work after detection.

This public case study contains no participant images, biometric templates, proprietary model files or unverified benchmark figures.
