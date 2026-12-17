# Zynq PBX

[PCB design](../../pcb-design/zynq-pbx/) · [Si32260 line module](../../pcb-design/module-fxs-32260/) · [Blackfin PBX predecessor](../08-blackfin-ip-pbx/)

The Zynq PBX pairs an **8-layer Zynq core board** with a **4-layer backplane**. The backplane follows the modular layout of the Blackfin PBX. Each plug-in Si32260 module provides two independent FXS ports, each with its own TIP/RING pair.

## System architecture

[![Zynq PBX showing eight dual-channel voice modules, the backplane and the Zynq processing system and programmable logic](../../pcb-design/zynq-pbx/images/architecture.svg)](../../pcb-design/zynq-pbx/images/architecture.svg)

The drawing illustrates eight modules serving **16 analog lines**. The core board layout follows the [MicroZed reference architecture](../../development-boards/microzed/). The installed module count, peripheral routing and exact PS/PL partition remain unconfirmed.

## Vivado hardware design

[IP connections, backplane signals and custom RTL](hardware/)

[![Proposed Vivado block design](hardware/vivado-pbx.svg)](hardware/vivado-pbx.svg)

## Voice and control paths

The design question is how to move a continuous stream of voice samples while software handles events such as a subscriber picking up the phone. The diagram proposes two paths.

| Path | Programmable logic (PL) | Processing system (PS) |
|---|---|---|
| Voice | A PCM/TDM interface separates incoming time slots and assembles outgoing frames. FIFOs buffer samples for AXI DMA. | DMA accesses DDR through an AXI high-performance port. Software consumes received buffers and prepares playback buffers. |
| Control | SPI and GPIO handle module selection, register access, reset and interrupts. | Software uses an AXI general-purpose port to configure the PL and read line status. |

For an incoming call, software selects a module and a channel to ring the correct phone. When the subscriber answers, the audio path must use the time slots assigned to that same line. A phone can ring correctly even when its audio is routed to the wrong slot.

## Software reference build

[Buildroot and Asterisk on ZedBoard](software/) adapts the FX08 echo and voicemail applications for an ARM Linux lab. The custom line-card driver and board boot configuration remain separate integration tasks.

## Integration checks

These checks describe how to validate the proposed architecture. No hardware measurements are reported here.

| Check | Method | Expected observation |
|---|---|---|
| Line identity | Exercise channels A and B separately on one module, then repeat on a second module. | Only the selected line changes state. |
| Receive mapping | Inject a tone on one line and compare captured PCM slots with the corresponding DDR buffer. | The tone appears in the assigned slot and channel buffer. |
| Transmit mapping | Send distinct sample patterns to two channels and inspect the outgoing TDM frames. | Each pattern stays in its assigned time slot. |
| Concurrent control | Read line status during full-duplex audio and monitor FIFO and DMA counters. | Buffer transfers continue without underruns or overruns. |
