# Zynq PBX — Core board and backplane

[PCB Design](../) · [FPGA and IP PBX project](../../projects/02-fpga-ip-pbx/)

The 8-layer Zynq core board plugs into a 4-layer backplane. The backplane follows the modular layout of the [Blackfin IP PBX](../blackfin-bf533-ip-pbx/#my-four-layer-design-based-on-ip08) and accepts dual-channel Si32260 modules.

## Board architecture

![Zynq core board connected through the backplane to a Si32260 module serving two FXS lines](images/architecture.svg)

| Board | PCB layers | Role |
|---|---:|---|
| Zynq core board | 8 | Hosts the processing system (PS) and programmable logic (PL) in one device. |
| PBX backplane | 4 | Connects the core board to the plug-in voice modules. |
| [Si32260 module](../module-fxs-32260/) | 2 | Provides two FXS ports for analog telephones. |

The diagram shows one module to illustrate the connection. FXS A and FXS B are the two independent lines on each module.
