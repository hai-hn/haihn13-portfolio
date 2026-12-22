# Blackfin IP PBX — Four-Layer PCB Design

[PCB Design](../) · [FX08 IP PBX](../../projects/08-blackfin-ip-pbx/) · [BF533 EZ-KIT Lite reference](../../development-boards/adsp-bf533-ezkit/)

[Why I moved the PBX from Blackfin to AM335x](../powerpbx-am335x-coreboard/#why-i-moved-from-blackfin-to-am335x)

## FX08 reference schematic

[FX08 IP PBX schematic, Rev. 1.0.1 (PDF, 6 pages)](schematic/FX08.pdf)

The FX08 has eight module headers. The diagram below shows eight single-channel FXS modules, each with a Si3210 and a Si3201. To trace the FX08 connections, follow the BF533 on page 2 and the CPLD on page 3 to the module headers on page 5 and the telephone jacks on page 6.

[![FX08 with eight single-channel FXS modules, BF533 SPORT connections, CPLD slot selection](images/fx08-astfin2.png)](images/fx08-astfin2.png)

[Full-size diagram (PNG)](images/fx08-astfin2.png) · [Technical reference (SVG)](images/fx08-astfin2.svg)

> Diagram note: the illustration's upper caption says SPORT1 for PCM, while the Astfin2 driver and schematic reference identify SPORT0 as the PCM path and SPORT1 as the module-selection control path. The original SVG remains available for technical reference.

The diagram shows how the Astfin2 0.4.0 driver selects each FX08 module through the CPLD over SPORT1 while SPORT0 carries PCM audio. The schematic specifies 256 MiB of NAND, while the kernel configuration declares 512 MiB. Check the installed device before using the partition offsets.

## My four-layer design based on IP08

I designed the four-layer Blackfin mainboard in Cadence OrCAD / Allegro using the IP08 schematic as a reference. This design uses four [dual-channel Si32260 modules](../module-fxs-32260/) for eight FXS ports.

[47-pin and 60-pin comparison](images/module-pin-reference.svg) · [Pin mapping and clock timing](pin-map.md)

### Earlier PCB revision

These two views document an earlier revision of the mainboard. The final layout files are unavailable.

**3D component placement** — The four pairs of module headers sit above the power circuits on the right.

[![3D view of the Blackfin IP PBX mainboard with the LED row and four pairs of module headers](images/bf533-pbx-3d.webp)](images/bf533-pbx-3d.webp)

**PCB routing** — The same board orientation makes it easy to trace the connections from the headers on the left to the module connectors on the right.

[![PCB layout showing copper traces, vias and connector footprints on the earlier board revision](images/bf533-pbx-routing.webp)](images/bf533-pbx-routing.webp)

## CPLD functions on the eight-port board

![Address decoder and module selection](images/cpld-functions.svg)

The CPLD handles two separate selection tasks.

| Logic block | Function | Verification check |
|---|---|---|
| Address decoder | Decode Blackfin bus accesses and assert the select for the addressed peripheral. | Access each mapped peripheral in turn and check that unrelated selects remain inactive. |
| Module selector | Route control transactions to the selected Si32260 module. | Address each of the four devices and verify both FXS channels independently. |

The [Si32260 dual ProSLIC](https://www.skyworksinc.com/-/media/skyworks/sl/documents/public/data-sheets/si32260-61.pdf) provides FXS functionality. Each module serves two analog phones. Module selection and PCM time-slot assignment are separate operations.

## IP08 reference architecture

![IP08 reference design with external memory, dual Ethernet and voice module interfaces](images/ip08-reference.svg)

The IP08 v1.0 and v1.1 schematics document the following subsystems. The diagram uses the v1.1 component references.

| Subsystem | IP08 reference | Design role |
|---|---|---|
| Working memory | MT48LC32M16A2P, 32M × 16 (64 MiB) | SDRAM for the processor |
| Boot storage | M25P20 SPI flash and NAND flash | U-Boot starts from SPI flash and loads uClinux from NAND. |
| Network | Two DM9000A controllers, U5 and U9 | Each connects to the processor through a 16-bit external bus interface. |
| Telephony | Four module connectors and CPLD logic | Shared PCM timing and control for FXS/FXO modules. Connector count alone does not determine the number of subscriber lines. |

The IP08 processor sheet labels U1 as BF532 and also lists a BF533 ordering code. The fitted part on my board remains unconfirmed. See the [hardware reference comparison](../../projects/08-blackfin-ip-pbx/docs/Hardware_Reference_Review.md).

## IP08 reference schematic — CPLD and external bus

![IP08 v1.1 CPLD signal groups and peripheral selects](images/ip08-cpld.svg)

Sheet 5 of the ATCOM IP08 v1.1 schematic connects the Blackfin bank selects and bus strobes to U20, a Xilinx XC9572XL in a 100-pin TQFP. The same device connects to the peripheral select lines. The schematic identifies the nets. Confirming address ranges, decode equations and wait states requires additional logic and firmware information.

| Interface | Signals to trace | Schematic sheets |
|---|---|---|
| SDRAM | SMS, SDRAM_CLK, SDRAM_CKE, SRAS, SCAS and SWE | 1, 2 |
| Ethernet | CSETH0 to U5 and CSETH1 to U9, with separate 25 MHz crystals | 2, 5 |
| NAND | NANDCE to the MT29F2G08AABWP | 2, 5 |
| USB | CSUSB, RDUSB and WRUSB to the ISP1362 | 4, 5 |
| Telephony | nCS1 through nCS8 across four module headers | 3, 5 |

For an Ethernet bring-up check, capture both chip selects while reading one controller at a time. If the same select responds to both addresses, compare the firmware address map with the CPLD decode before investigating the network stack.

## Power, clocks and reset

![Two DC regulators and reference clocks for the processor, Ethernet and USB](images/ip08-power.svg)

Sheet 6 shows two regulators fed by the same DC input. Sheet 3 adds four LM1117-3.3 regulators (U13–U16) for the module supplies. Sheet 1 shows the 1.2 V and 3.3 V rails alongside the reset supervisors. During bring-up, check the rails and reset release before probing the external bus.

The separate **2.048 MHz oscillator Y2** on sheet 3 supplies the PCM clock network. Follow PCLK1–PCLK4 to the four module headers and compare each clock with FSYNC. At the Si32260 target frame rate of 8 kHz, 2.048 MHz gives 256 bit periods per frame. The actual slot assignments depend on the firmware.

## Four-layer layout considerations

The SDRAM and Ethernet buses share routing space with the voice interfaces. A layout review should check reference-plane continuity under the clocks, the length of branches to the Ethernet controllers and the return path at signal-layer transitions. These are review criteria for a reconstruction.

## FXS voice interface

The Blackfin processor exchanges voice samples with the Si32260 ProSLIC over a synchronous serial port (SPORT). A separate SPI connection lets the processor configure the line interface and read its status while voice samples continue to flow.

![Blackfin voice and control paths to an analog telephone](images/voice-interface.svg)

This detail shows one FXS channel. Each Si32260 provides two such channels.

## Interface review

| Path | Function | Bring-up check |
|---|---|---|
| SPI | Configure the ProSLIC and read line status | Read a known register and check chip select, clock polarity and data timing. |
| SPORT | Carry transmit and receive PCM samples in assigned time slots | Capture bit clock, frame sync and both data directions together. Check the first data bit against the assigned slot. |
| DMA | Transfer sample blocks between SPORT and memory | Compare buffer completion intervals with the expected block duration. |
| FXS | Connect an analog telephone to the subscriber line interface | Correlate hook-state changes with the status reported over SPI. |

## Diagnosing a silent line

If the system detects an off-hook event but passes no audio, the control path is responding. Check frame sync and slot alignment at the ProSLIC before tracing the same samples into the receive buffer. This separates a serial timing problem from a buffer handling problem.

The checks above describe a validation procedure. See the [system case study](../../projects/08-blackfin-ip-pbx/) for uClinux and Asterisk integration.
