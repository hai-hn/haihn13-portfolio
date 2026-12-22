# FX08 IP PBX

## Overview

The FX08 reference design shown below uses eight single-channel Si3210/Si3201 modules. The BF533 carries PCM audio over SPORT0 and selects modules through the CPLD over SPORT1.

[![FX08 reference architecture with eight FXS modules, BF533 interfaces, CPLD slot selection](../../pcb-design/blackfin-bf533-ip-pbx/images/fx08-astfin2.png)](../../pcb-design/blackfin-bf533-ip-pbx/images/fx08-astfin2.png)

[Full-size diagram (PNG)](../../pcb-design/blackfin-bf533-ip-pbx/images/fx08-astfin2.png) · [Technical reference (SVG)](../../pcb-design/blackfin-bf533-ip-pbx/images/fx08-astfin2.svg) · [FX08 schematic (PDF)](../../pcb-design/blackfin-bf533-ip-pbx/schematic/FX08.pdf)

> Diagram note: the illustration's upper caption says SPORT1 for PCM, while the Astfin2 driver and schematic reference identify SPORT0 as the PCM path and SPORT1 as the module-selection control path. The original SVG remains available for technical reference.

**My eight-port design.** I designed a four-layer Blackfin mainboard in Cadence OrCAD / Allegro, ported uClinux and integrated Asterisk. Four plug-in Si32260 modules provide two FXS ports each. The integration challenge was to keep audio moving in both directions while the software handled line events and call setup.

[Mainboard layout and 3D view](../../pcb-design/blackfin-bf533-ip-pbx/#earlier-pcb-revision) · [Dual FXS module](../../pcb-design/module-fxs-32260/) · [Hardware references](docs/Hardware_Reference_Review.md)

## Firmware build

I built the PBX firmware from **Astfin2 0.4.0**. The [build and driver walkthrough](software/) traces the FX08 board configuration, Zaptel driver, SPORT0 DMA buffers and Asterisk startup.

## How a call moves through the system

```mermaid
flowchart TB
    phone["8 analog telephone lines"] <--> slic["4 × Si32260 dual FXS modules"]
    slic <-->|PCM / TDM| sport["Blackfin SPORT"]
    sport <-->|RX and TX DMA| ram["Audio buffers in RAM"]
    ram <--> drv["uClinux telephony driver"]
    slic <-->|Registers and line events| ctrl["SLIC control and module selection"]
    ctrl <--> drv
    drv <--> ast["Asterisk"]
    ast <-->|SIP and RTP| net["VoIP network via Ethernet"]
```

**Voice path.** Each Si32260 converts analog speech to PCM samples. SPORT receives the shared TDM stream and DMA moves samples into memory. The transmit path carries playback samples back to the corresponding telephone line.

**Control path.** The CPLD selects the module for a control transaction. Software must also identify the channel within that module. The PCM time slot determines where the audio appears in the frame. Selecting a module alone does not identify the audio slot.

## Debugging example · A call connects but one side is silent

A successful call setup establishes that signaling works. To isolate missing audio, follow one direction at a time.

| Checkpoint | What to inspect |
|---|---|
| Phone to SPORT | Apply a tone to one line. Check the frame sync, bit clock and the slot carrying the tone. |
| SPORT to RAM | Compare the active slot with the receive buffer and check DMA completion events. |
| RAM to network | Check that the corresponding Asterisk channel receives samples and that outgoing RTP carries the tone. |
| Return path | Trace incoming RTP through the transmit buffer and SPORT to the same line. |

This is a diagnostic procedure. The original captures, firmware revisions and measured timing results are unavailable in this repository.

## Hardware evolution

The custom board uses four dual-channel modules. The [FX08 reference](../../pcb-design/blackfin-bf533-ip-pbx/#fx08-reference-schematic) shows eight single-channel modules. Its slot codes and chip selects apply to that reference design.

Recurring software faults and the end of support for my Blackfin uClinux release led me to move to [SunOcean PowerPBX on AM335x](../../pcb-design/powerpbx-am335x-coreboard/#why-i-moved-from-blackfin-to-am335x). I retained the modular line interface and expanded from eight to sixteen FXS ports.

## Engineering notes

The processor analysis uses the ADSP-BF533 as a reference. The exact fitted part, SPORT instance, slot map and driver versions still need confirmation from the original build.

- [System architecture](docs/System_Architecture.md) · [Si32260 interface](docs/Si32260_Interface.md)
- [SPORT and TDM](docs/SPORT_TDM_Interface.md) · [DMA buffering](docs/DMA_Architecture.md)
- [uClinux and Asterisk](docs/uClinux_Asterisk_Integration.md) · [Validation plan](docs/System_Validation.md)
- [Reference inventory](docs/Reference_Review.md) · [Datasheets](datasheets/)
