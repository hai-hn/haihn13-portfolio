# System Architecture and Integration

## Engineering objective
Integrate a Blackfin ADSP-BF533 processor, an Si32260 analog subscriber line interface, PCM audio transfer, embedded Linux, and a VoIP application into one working IP PBX.

## Conceptual functional partitions
1. **Analog line subsystem:** Si32260 ProSLIC provides the analog FXS line interface and associated line-control functions.
2. **Real-time voice data subsystem:** SPORT serializes/deserializes PCM samples; a TDM scheme can map multiple channels onto one serial link when supported by the configured hardware.
3. **Data movement:** DMA can transfer continuous samples between SPORT and system memory with reduced CPU service frequency.
4. **Control plane:** ProSLIC configuration and events are logically distinct from sample transport.
5. **Software plane:** uClinux drivers and Asterisk integrate the voice hardware with VoIP services.

## Design-review questions
- Which side is the PCM clock and frame-sync master?
- Which SPORT port and pins are used? Are both directions on a shared frame?
- What are the PCM sample encoding, word length, active slots, and sample rate?
- How do buffers move from the SPORT/DMA side to the application-side voice stack?
- Which operations run in IRQ/bottom-half/kernel thread/user space?
- What is the end-to-end path from an FXS handset to SIP/RTP, including any codec/transcoding?

## Avoid conflating systems
This project is an **ADSP-BF533 embedded PBX**. The separate Zynq/FPGA PBX is documented elsewhere and may use a different datapath, peripheral architecture, and Linux stack.
