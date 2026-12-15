# Si32260 ProSLIC integration

The Si32260 family provides dual analog subscriber-line functionality and digital voice/control interfaces. In this project the SLIC is the boundary between the analog handset and the Blackfin sampled-data system.

## Logical interface

| Direction (relative to Blackfin) | Function |
| --- | --- |
| SLIC to processor | PCM sample stream from the analog line (SLIC DTX to SPORT receive data) |
| Processor to SLIC | PCM samples to the analog line (SPORT transmit data to SLIC DRX) |
| Shared timing source to interfaces | Bit clock and frame synchronization |
| Bidirectional control | SPI-based configuration and status; interrupt/reset signals where supported and connected |

Si32260 is a dual-channel FXS device; the number of installed devices is not established by the reference pack.

## PCM configuration

A narrowband 8 kHz stream has one sample period every 125 microseconds. Choose a supported serial bit clock and assign non-overlapping positions for every enabled channel. Both endpoints must agree on timing edge, framing, sample format (companded or linear), data order and slot width. Host TX and RX slot mappings are independently configurable. Multi-device transmit outputs must not drive the shared bus simultaneously.

## SPI and line control

Use the device control interface to configure channel state, sample format/positions, and line behavior; use status and interrupts to handle events. Keep the low-rate control path independent of the periodic SPORT/DMA audio path. The actual chip-select topology, addressing scheme, register configuration and initialization sequence are pending original firmware/schematic review.

## Board and power integration

A ProSLIC incorporates analog line/audio conversion and digital control. Its line-power support has different electrical requirements from the processor's digital supply. The vendor evaluation layout and designer's guide show why component placement, switching-current paths, noise, heat and clock continuity must be reviewed. Final hardware bring-up must follow the vendor documentation and electrical safety procedures.

## Validation

- Verify access to each SLIC channel independently; log initialization failures and status.
- Ensure audio timing is stable according to the selected documented clock configuration before streaming.
- Test a known digital sample pattern for each transmit and receive slot.
- Test analog hook/ring events and two-way speech only using the intended protected test equipment and setup.
- Cross-check slot mapping against the exact register settings and waveform captures.

Reference: AN381, sections 2.2–2.3 and 3, and the publicly available vendor product description. The source pack also includes a PDF labeled Confidential; its original contents, register tables and illustrations are deliberately not reproduced. This is an interface-level engineering description, not a recovered driver listing.
