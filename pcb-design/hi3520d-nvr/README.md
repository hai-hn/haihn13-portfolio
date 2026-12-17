# Hi3520D NVR — High-speed PCB design

[PCB Design](../) · [Hi3520D DVR reference architecture](../../development-boards/hi3520d/)

The Hi3520D NVR uses a **4-layer PCB**.

## Component placement

The Hi3520D sits between the DDR memory and the CX26828 video decoder. Both SATA connectors are on the lower edge, opposite the network and display connectors.

[![Simplified placement of the Hi3520D, DDR, CX26828, power stages and connectors](images/placement.svg)](images/reference.webp)

[Original reference drawing, sheet 2 of 17](images/reference.webp) · Huawei Tech Co., Ltd.

The drawing above shows selected blocks from the DVR reference sheet. It omits unreadable labels and is not to scale.

## High-speed layout review

| Interface | What to check in the routed PCB |
|---|---|
| DDR | Compare each data group with its strobe and inspect the clock routing around the processor. |
| SATA0 and SATA1 | Follow each transmit and receive pair to its connector. Check pair spacing and reference-plane continuity at layer changes. |
| HDMI | Check the differential pairs from the processor to the upper edge for skew and discontinuities. |
| Ethernet | Inspect the routing near the RJ45 connector and its separation from the power stages. |

The placement sheet does not establish the PCB stack-up, trace impedance or measured timing margins.
