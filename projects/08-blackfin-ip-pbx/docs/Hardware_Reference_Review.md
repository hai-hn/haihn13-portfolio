# Hardware architecture: reference design comparison

The objective is to reconstruct the architectural reasoning of a Blackfin embedded PBX from historical design references without treating third-party designs or processor-family reference files as the actual assembled product.

## Reference design partitions

| Evidence | Processor | Network and memory | Voice connection |
| --- | --- | --- | --- |
| IP04 third-party schematic (3 sheets) | BF532 symbol | DM9000A Ethernet, SDRAM, NAND/SPI flash and CPLD | Modular analog telephony connector; SPORT0 PCM signals and control signals |
| IP08 v1.0/v1.1 third-party schematics (6 sheets each) | BF532 in symbol/title; BF533 ordering text also appears on processor sheet | Two DM9000A devices, SDRAM, NAND, serial flash, CPLD | Four module connectors; shared PCM and control infrastructure |
| Historical BF531 circuit-R2 (legacy CAD text identifiers) | BF531 symbol | DM9000A, SDRAM and parallel NOR flash | SPORT0/1 and SPI connector signals; line module not established |
| Historical BF527 mainboard (legacy CAD/netlist) | BF527 socket | MII/RMII PHY, SD/MMC and other peripherals | WM8750 audio-codec identifiers; Si32260 not established |
| Portfolio PBX | Blackfin + Si32260; exact board/processor revision to confirm | Ethernet and Linux integration; board-specific implementation pending | Four plug-in modules, each with one Si32260 and two FXS ports |

## What the IP08 reference illustrates

The [four-layer PCB](../../../pcb-design/blackfin-bf533-ip-pbx/) was designed in Cadence OrCAD / Allegro using IP08 as its schematic reference. The original layout and exact IP08 revision used for the design remain unavailable.

- Sheet 1: CPU, system memory pins, SPORT pins, SPI, GPIO, boot-mode straps, reset, oscillator and JTAG. The bidirectional PCM data connectors use the processor's RX and TX directions.
- Sheet 2: two parallel-interface Ethernet controllers and external memories. The serial-flash annotation describes an example bootloader that loads uClinux from NAND; it is not proof of the custom project's boot sequence.
- Sheet 3: telephony modules, their power supplies, clock distribution and connector selection; v1.1 contains buffered clock branches and alternative strap/population positions, illustrating timing/load and module-compatibility concerns.
- Sheets 4–6: additional I/O, CPLD decoding and supply conversion.

The IP08 processor symbol/title and ordering annotation do not agree. The BF531/BF532/BF533 data sheet explains why a family-compatible symbol can be reused, but a BOM, device marking or board revision is necessary to identify the installed silicon.

## Integration lessons

1. Keep synchronous PCM voice and register/event control as separate functional interfaces.
2. Define a single shared audio timing reference; avoid connecting two clock/frame-sync drivers or conflating SPORT transmit-valid with frame sync.
3. Budget both serial clock fan-out and shared-data-bus contention, including signal integrity at each module.
4. Validate Ethernet and memory timing independently before bringing up voice/IP services.
5. Preserve revision-specific power sequencing and line-module compatibility; review protection, isolation, clearances and thermal performance with the appropriate hardware documentation.

The BF527 PCB and legacy Protel schematics were inspected at format/identifier level, not rendered in the original EDA tool. No physical board layout, net-by-net connectivity report, DRC pass, or build result is claimed.

For further reading: [Reference review](Reference_Review.md), [System architecture](System_Architecture.md), [SPORT/TDM](SPORT_TDM_Interface.md), [Si32260 interface](Si32260_Interface.md).
