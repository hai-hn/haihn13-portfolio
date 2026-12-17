# Zynq PBX — Core board and backplane

[PCB Design](../) · [Zynq PBX project](../../projects/02-zynq-pbx/) · [Si32260 module](../module-fxs-32260/)

The 8-layer Zynq core board plugs into a 4-layer backplane. The backplane follows the modular layout of the [Blackfin IP PBX](../blackfin-bf533-ip-pbx/#my-four-layer-design-based-on-ip08) and accepts dual-channel Si32260 modules.

## Board architecture

[![Eight dual-channel Si32260 modules with 16 FXS lines above a Zynq core board](images/architecture.svg)](images/architecture.svg)

| Board | PCB layers | Role |
|---|---:|---|
| Zynq core board | 8 | Hosts the processing system (PS) and programmable logic (PL) in one device. |
| PBX backplane | 4 | Connects the core board to the plug-in voice modules. |
| [Si32260 module](../module-fxs-32260/) | 2 | Provides two FXS ports for analog telephones. |

The illustrated configuration uses eight Si32260 modules for 16 FXS lines. Each module serves two independent TIP/RING pairs. The lower section follows the [MicroZed architecture](../../development-boards/microzed/). The slot count, peripheral connections and PS/PL partition are illustrative pending confirmation against the PBX schematic.
