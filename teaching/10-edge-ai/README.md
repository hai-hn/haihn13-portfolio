# 10 — Edge AI

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [KV260 Smart Camera architecture](../../projects/06-smart-camera/)

## Which stage limits a smart camera when more faces enter the frame?

Trace a frame through decode, preprocessing, detection, face crops, embedding and matching. Identify which operations run once per frame and which repeat for every valid face.

## Suggested exercise

For a tightly packed 1920 × 1080 NV12 frame, estimate one DDR transfer at 30 frames per second. Then plan a comparison of zero, one and three faces using synthetic or approved inputs.

## What to submit

Show the calculation of 93.312 MB/s per full-frame pass. Separate this estimate from inference traffic. Specify timestamps for each processing stage and label any unmeasured values as estimates.
