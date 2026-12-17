# SunOcean PowerPBX — AM335x Core Board

**Commercial IP PBX · SunOcean Technology · Rev. 1.0 · 2015**

I designed a custom processor board around the Texas Instruments AM335x for SunOcean’s commercial PowerPBX system. The board replaced the BeagleBone Black used during development.

[![PowerPBX Core Board Rev. 1.0, top view with the AM335x footprint at U5](images/powerpbx-rev1.webp)](images/powerpbx-rev1.webp)

*PowerPBX Core Board Rev. 1.0. The silkscreen identifies SunOcean Technology and the 2015 design date.*

## Hardware design

The core board hosts the processor. The telephony carrier connects the system to analog phones through eight plug-in modules, each with one dual-channel Si32260 ProSLIC. Together they provide 16 FXS ports.

| Assembly | Function |
|---|---|
| PowerPBX core board | TI AM335x processing platform. The central BGA footprint is marked U5 in the PCB view. |
| Telephony carrier | CPLD and connections for the eight line modules |
| FXS modules | Two analog subscriber lines per Si32260 |

[TI AM335x architecture](../../technical-notes/01-processor-and-soc-architecture/texas-instruments/am335x/) · [Blackfin 8-port design](../blackfin-bf533-ip-pbx/) · [PCB Design](../)
