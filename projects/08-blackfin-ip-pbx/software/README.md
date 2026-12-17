# FX08 firmware build and driver architecture

I used Astfin2 0.4.0 as the starting point for my Blackfin PBX firmware. The source references below describe the archived FX08 target. The custom board uses four dual-channel Si32260 modules. Its final patches, build configuration and binary have not been matched to this archive.

[Browse Astfin2 source](astfin2-0.4.0/) · [Build FX08 firmware](BUILD.md) · [Example configuration](fx08.config) · [Archive changes](ARCHIVE.md)

## From configuration to firmware

| Stage | Source in astfin2-0.4.0 | What it controls |
|---|---|---|
| Configure | `Makefile`, lines 45–76 and 171–186 | `make menuconfig` selects options. With a configuration in place, `make` builds the selected targets through `world`. |
| Board support | `package/uClinux-dist/vendors/uCpbx/FX08/config.linux-2.6.x`, line 124 | The supplied Linux 2.6.x configuration selects `CONFIG_BF533=y`. The adjacent `pre_config/` directory contains board patches. |
| Telephony | `package/zaptel/zaptel.mk`, lines 29–65 and 118–131 | The OSLEC option selects Zaptel 1.4.9.2. The other branch selects 1.4.10.1. The recipe links the board driver sources into the Zaptel build. |
| PBX | `package/asterisk/asterisk.mk`, lines 19–24 | The recipe specifies Asterisk 1.4.21.2 and an external download site. |
| Package | FX08 vendor `Makefile`, lines 137–145 | The image rule converts the binary, compresses it with gzip and invokes mkimage to produce a Blackfin Linux uImage. |
| Start services | FX08 vendor `rc`, lines 90–99 and 167–200 | The startup script connects persistent Asterisk directories, runs startup scripts and requests a module reload. |

This is a source review. Rebuilding requires the matching toolchain, package downloads and saved configuration. No build or hardware test was run for this review.

## Audio path

The following paths are relative to `package/sources/zaptel/`.

```mermaid
flowchart LR
    S["FX08 line modules"] <-->|PCM / TDM| P["SPORT0"]
    P --> R["DMA1 RX"]
    R --> W["wcfxs receive"]
    W --> Z["Zaptel"]
    Z --> T["wcfxs transmit"]
    T --> D["DMA2 TX"]
    D --> P
    Z <--> A["Asterisk"]
```

1. In `wcfxs.c:1972`, the driver passes `regular_interrupt_processing` and `ZT_CHUNKSIZE` to `bfsi_sport_init`.
2. In `bfsi.c:623–721`, the SPORT0 path sets up two rows per direction. Each row holds eight interleaved channels, with one byte per channel per sample instant.
3. The receive interrupt handler selects the buffer halves and invokes the callback in `bfsi.c:857–898`. The callback prepares transmit data first, then processes received data in `wcfxs.c:1062–1063`.
4. In `wcfxs.c:514–582`, transmit preparation calls `zt_transmit` and interleaves the channel samples. Receive preparation separates the channels and calls `zt_receive`.

For example, channel index 5 occupies byte offsets 5, 13, 21 and 29 in successive eight-byte frames. This indexing helps isolate slot-mapping errors when inspecting an RX buffer.

## Module selection

The SPORT-based control branch uses SPORT1 for SPI-style transactions. The build also supports hardware SPI. See `sport_interface.c` and `wcfxs.c:271–303, 587–614`.

| Signal | FX08 role |
|---|---|
| PF9 / nCSB | Send a new slot-selection byte when the requested card changes. |
| PF8 / nCSA | Transfer register commands and data for the selected card. |
| PF4 | Reset the line-interface devices. |

For zero-based card indices 0–3, the selection bytes are 0x01–0x04. For indices 4–7, they are 0x41–0x44. For example, index 5 uses 0x42. This byte selects a physical module. It does not set a PCM time slot or choose a channel on a dual-channel Si32260.

[FX08 schematic and slot diagram](../../../pcb-design/blackfin-bf533-ip-pbx/#fx08-reference-schematic) · [System case study](../)

## Archive identification

`astfin2-0.4.0.tar.gz` · SHA-256

`cb2ce66cbdd00105b9265cf10854c8b6b9aa7810d8222648cb6bec91f43ed96b`
