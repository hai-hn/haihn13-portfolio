# Smart Camera — Face enrollment and recognition on Kria KV260

[Project index](../../#project-index) · [KV260 board and hardware architecture](../../development-boards/kria-kv260/)

<img align="left" width="270" hspace="16" src="../../development-boards/kria-kv260/images/kv260.jpg" alt="AMD Kria KV260 Vision AI Starter Kit">

I integrated Yocto-based Linux on the Arm Cortex-A53 cores with a Deep Learning Processing Unit (DPU) in the programmable logic of the Kria KV260. The Smart Camera project explores how to use this platform to register a face and recognize it in later camera frames.

**Project scope.** The platform integration is documented in the board notes. The C++ application flow and CPU/DPU partition below describe the intended design. Model-specific deployment and recognition performance remain to be verified.

<br clear="all">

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
