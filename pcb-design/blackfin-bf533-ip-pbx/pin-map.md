# IP08 v1.1 — Blackfin, CPLD and Si32260 interface

[Back to the four-module PBX](README.md)

The mainboard pin numbers below come from ATCOM IP08-v1.1_sch.pdf, sheets 1, 3 and 5. U1 numbers follow the 176-lead drawing, not a BGA footprint. The custom board uses four dual-channel modules. Its original module netlist, CPLD equations and firmware register settings are unavailable.

![PCM and module header signal paths](images/ip08-pins.svg)

## PCM voice bus

| Net | Blackfin U1 | Header pin | Direction and timing |
|---|---|---:|---|
| PCLK | RSCLK0 76 via R5, TSCLK0 72 via R12 | 1 | Y2 pin 3 supplies 2.048 MHz. U17 distributes four branches through R214–R217. |
| FSYNC | RFS0 75 via R6 | 7 | The Si32260 requires an 8 kHz input. Check the DSP frame-sync output configuration. TFS0 pin 69 is not routed to the header. |
| DTX | DR0PRI 74 via R7 | 5 | Module transmits, DSP receives. |
| DRX | DT0PRI 68 via R13 | 3 | DSP transmits, module receives. |

At 2.048 MHz one clock period is 488.28 ns. A 125 µs frame contains 256 bit periods. Eight 8-bit channels occupy 64 bits per direction, or 128 bits for eight 16-bit channels. These are capacity calculations. Firmware determines the actual sample format, offsets and active slots.

For a logic analyzer capture, trigger on FSYNC and count 256 PCLK cycles between consecutive frames. Check data on both lines against the configured PCM clock edge. The Si32260 timing table specifies 25 ns setup and 20 ns hold for DRX and FSYNC at the falling PCLK edge.

## Control path to U20

| U1 signal and pin | Net | XC9572XL U20 pin |
|---|---|---|
| TSCLK1 61, also wired to RSCLK1 65 | CLK1 | 53 |
| TFS1 60, also wired to RFS1 64 | FS1 | 54 |
| DT1PRI 59 / DR1PRI 63 | DT1 / DR1 | 68 / 56 |
| PF8 36 / PF9 35 | nCSA / nCSB | 63 / 58 |
| PF12 32 | nPWR | 52 |
| Dedicated SPI SCK 53, MISO 54, MOSI 55 | SCLK, SDO, SDI | 92, 49, 50 |

Both SPORT1 and dedicated SPI reach the CPLD. The SPORT1 control path in the overview is a reconstruction from the driver analysis. The drawing alone does not establish the active CPLD route, serial clock frequency or SPI mode. Measure BBSCLK on header pin 8 during a register transaction. It is separate from the continuous PCM clock on pin 1.

## Module headers

The following table follows the fitted links **as drawn**. Numbers in parentheses are U20 pins. The options R205, R207 and R209 marked NC can change the selection pattern.

| Header | Pin 1 / pin 8 | Pin 6 | Pin 14 | Pin 15 |
|---|---|---|---|---|
| J100 | PCLK1 / BBSCLK1 | nCS1 (96) | nCS2 (1) | VOUT1 |
| J200 | PCLK2 / BBSCLK2 | nCS3 (97) | nCS4 (6) | VOUT2 |
| J300 | PCLK3 / BBSCLK3 | nCS5 (8) | nCS6 (10) | VOUT3 |
| J400 | PCLK4 / BBSCLK4 | nCS7 (11) | nCS8 (12) | VOUT4 |

- Pin 8 carries BBSCLK from U20 pin 55 through R109 and U4. Pins 10 and 12 carry BBSDI and BBSDO from the nets at U20 pins 59 and 64.
- Pin 2 is nRST (PF4, U1 pin 47). Pin 4 is nINT (PF1, U1 pin 50 via R47).
- Pin 15 is the local 3.3 V supply. Pin 19 is VUNREG. Pins 18 and 20 are ground. Pins 9, 11, 13, 16 and 17 are marked unconnected.

## Si32260 and Si32261 — pinout and ringing supply

For the same package, both dual FXS devices share the PCM and SPI pin assignments below. The key difference for ringing is the maximum battery supply voltage (Skyworks, Table 19).

| Device | Maximum VBAT |
|---|---:|
| Si32260 | −110 V |
| Si32261 | −140 V |

The Si32261 allows more voltage headroom for ringing. These ratings describe the DC supply limit. The actual AC ringing voltage at TIP and RING depends on the configured waveform, load and power circuit.

These are IC pin numbers from the [Skyworks Si32260/61 datasheet](https://www.skyworksinc.com/-/media/skyworks/sl/documents/public/data-sheets/si32260-61.pdf), sections 7.1 and 7.2. Check the module package before probing. The header-to-IC routing still requires the module schematic or a continuity check on an unpowered board.

| Signal | 47-pin, 6 × 8 mm | 60-pin, 8 × 8 mm |
|---|---:|---:|
| Reset | 11 | 13 |
| INTB / DTXENB | 12 | 14 |
| FSYNC | 13 | 15 |
| PCLK | 14 | 17 |
| DTX | 15 | 18 |
| DRX | 16 | 19 |
| CSB | 27 | 30 |
| SCLK | 28 | 31 |
| SDO | 29 | 32 |
| SDI | 30 | 33 |

Each device has a single CSB input for both channels. Verify which header select reaches CSB before assigning a module address. The two select nets on a header do not identify the two PCM channels.

## Si32261 module — separate schematic reference

The archived Si32261 drawing shows two FXS line interfaces, each with its own TIP/RING pair and DC/DC circuit. The pin numbers printed beside the device match the 60-pin column above. This drawing alone does not establish which module revision was fitted to either PBX.

| 2 × 10 header | Signal | Si32261 pin |
|---|---|---|
| 1 / 7 | PCLK / FSYNC | 17 / 15 |
| 3 / 5 | DRX / DTX | 19 / 18 |
| 2 / 4 | RESET / INT | 13 / 14 |
| 8 | SCLK | 31 |
| 10 / 12 | SDI / SDO | 33 / 32 |
| 6 and 14 | Both appear labeled CS | CSB is pin 30 |

**Chip-select compatibility.** The IP08 v1.1 reference routes separate selects to pins 6 and 14 with the links shown above. The module image appears to use the same CS label twice. Check the original netlist or measure continuity between pins 6 and 14 on the disconnected module. If they share a net, verify that the carrier cannot drive them to opposite levels before connecting the module.

The module drawing names PCLK and FSYNC without specifying their frequency. The 2.048 MHz clock above comes from the IP08 reference schematic.
