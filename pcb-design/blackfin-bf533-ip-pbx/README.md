# Blackfin IP PBX — Voice Interface Design

[PCB Design](../) · [System project](../../projects/08-blackfin-ip-pbx/) · [BF533 EZ-KIT Lite reference](../../development-boards/adsp-bf533-ezkit/)

## Hardware architecture

The Blackfin processor exchanges voice samples with the Si32260 ProSLIC over a synchronous serial port (SPORT). A separate SPI connection lets the processor configure the line interface and read its status while voice samples continue to flow.

![Blackfin voice and control paths to an analog telephone](images/voice-interface.svg)

The diagram shows logical interfaces. The ADSP-BF533 is the processor reference for this case study. The fitted processor, PCB revision, line count and physical routing remain unverified.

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
