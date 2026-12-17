# Zynq PBX — Core board and backplane

[PCB Design](../) · [FPGA and IP PBX project](../../projects/02-fpga-ip-pbx/)

The PBX uses two PCBs. The core board carries the Zynq SoC. The backplane connects the core board to the rest of the telephone system.

## Board architecture

![Zynq core board with processing system and programmable logic connected to the PBX backplane](images/architecture.svg)

| Board | PCB layers | Role |
|---|---:|---|
| Zynq core board | 8 | Hosts the processing system (PS) and programmable logic (PL) in one device. |
| PBX backplane | 4 | Provides the physical interconnect between the core board and PBX hardware. |

The diagram shows the board boundary. It omits connector pin assignments and signal directions.
