# BeagleBone Black IP PBX — 16-Port FXS Carrier Board

[PCB Design](../) · [BeagleBone Black hardware](../../development-boards/beaglebone-black/) · [Blackfin 8-port design](../blackfin-bf533-ip-pbx/)

I designed this carrier to use a BeagleBone Black as the processor board in place of the Blackfin processor. Eight plug-in modules provide **16 analog telephone ports**. Each module carries one dual-channel Si32260 ProSLIC.

## Earlier PCB revision

| 2D routing layout | 3D board view |
|:---:|:---:|
| [![PCB layout showing routing and component placement](images/pcb-layout-early.webp)](images/pcb-layout-early.webp) | [![3D rendering showing module headers and status LEDs](images/pcb-illustration.webp)](images/pcb-illustration.webp) |

*These views document an earlier stage of the design. Component placement and routing may differ from the final board.*

## System architecture

![BeagleBone Black and CPLD carrier with eight Si32260 modules and sixteen FXS ports](images/architecture.svg)

The BeagleBone Black connects to the carrier through the P8 and P9 expansion headers. The carrier houses the CPLD and the plug-in telephony modules. Each FXS port serves one analog telephone.

| Design | Processor platform | Si32260 modules | FXS ports |
|---|---|---:|---:|
| [Blackfin IP PBX](../blackfin-bf533-ip-pbx/) | Blackfin mainboard | 4 | 8 |
| BeagleBone IP PBX | BeagleBone Black and custom carrier | 8 | 16 |

The port pairs in the diagram illustrate channel counts. The final connector numbering, CPLD logic, pin assignments and clock routing remain unverified for this revision.

[Si32260 dual-channel ProSLIC datasheet](https://www.skyworksinc.com/-/media/skyworks/sl/documents/public/data-sheets/si32260-61.pdf)
