# System architecture and integration

## Engineering objective

Integrate Blackfin processor-based embedded software and a Si32260 analog telephony interface with sampled audio, peripheral control, memory data movement and VoIP call processing. Project experience includes the Blackfin SPORT/Si32260 interface, uClinux build/porting and Asterisk integration; exact board and firmware revisions are still being reconciled with the archived references.

```mermaid
flowchart TB
  NET["VoIP network: SIP signaling / RTP media"] <--> AP["Asterisk on uClinux"]
  AP <--> DRIVER["Telephony / networking drivers"]
  DRIVER <--> MEM["Blackfin CPU + system memory"]
  MEM <-->|RX/TX DMA| SPORT["SPORT PCM/TDM"]
  MEM --> CTRL["SPI / GPIO control"]
  SPORT <-->|PCM samples| SLIC["Si32260 dual FXS interface"]
  CTRL <-->|Configuration / events| SLIC
  SLIC <--> PHONE["Analog subscriber lines"]
  ETH["Ethernet interface"] <--> MEM
  ETH <--> NET
```

This is a logical diagram rather than an electrically verified schematic. The architecture has two main paths: continuous bidirectional voice samples and event-driven line/control signaling. The real-time transfer boundary is SPORT/DMA, while the driver/application boundary is defined by the historical implementation.

## Subsystems and evidence

| Subsystem | Engineering concern | Evidence status |
| --- | --- | --- |
| Processor/memory | Boot mode, external memory, interrupt and DMA resources | BF531/532/533 reference reviewed; installed board version unresolved |
| SPORT | Serial bit clock, frame sync, word alignment, slot mapping | Blackfin multichannel behavior verified in reference; exact board wiring pending |
| SLIC | Analog line interface, PCM, register control and events | Si32260 identified by project description and vendor references |
| Network | Ethernet controller, address mapping and drivers | DM9000A shown in BF531 and IP04/IP08 references; BF527 material has a PHY-oriented interface |
| OS | uClinux boot and device-facing integration | Port/build experience described; build artifacts/version pending |
| Application | Asterisk call signaling and media | Integration experience described; exact channel driver/configuration pending |

See [hardware reference review](Hardware_Reference_Review.md) for design provenance and [source review](Reference_Review.md) for all reviewed documents. Do not combine BF531 and BF527 files or third-party IP08 drawings into a fictitious final board.

## Relevance to SoC integration

This case illustrates processor/peripheral integration, a real-time data plane, asynchronous software servicing, memory subsystem configuration, driver bring-up and subsystem validation. These are useful foundations for FPGA-based SoC prototyping but do not establish experience with a particular ASIC emulation platform.
