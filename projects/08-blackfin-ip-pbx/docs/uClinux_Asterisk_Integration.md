# uClinux, Drivers and Asterisk Integration

## Background
The project involved building/porting **uClinux** for the Blackfin platform and integrating **Asterisk** for IP PBX operation. This page documents the architectural boundaries without assuming unverified source details.

[Astfin2 0.4.0 build and driver walkthrough](../software/) documents the FX08 source tree and the Zaptel calls in the reference driver.

## Expected integration layers
```text
Asterisk / SIP and RTP
          |
   Audio/channel integration
          |
     OS driver interface
          |
  SPORT/DMA and SLIC control
          |
       Si32260 FXS
```

## Topics for technical review
1. Boot process and board-support modifications.
2. Kernel, toolchain, and userspace compatibility.
3. SPORT/DMA initialization and sample-buffer access.
4. SLIC register initialization and telephony line events.
5. Asterisk channel integration: how samples and hook/ring events are exposed to call logic.
6. SIP/RTP media framing, jitter buffering, transcoding, and resource constraints.
7. Diagnostics for calls that connect but have one-way or distorted audio.

## Evidence pending
- Kernel and Asterisk versions deployed on the custom board.
- Exact Asterisk integration mechanism and driver API.
- Bootloader, toolchain, kernel configuration, patches and logs.
- Ethernet interface/controller and driver.
- Performance and call-capacity measurements.

Do not publish third-party or employer-confidential source code without permission.

## Reference-derived bring-up sequence (not a historical build log)

1. Establish CPU/clock/reset/debug and a working serial console.
2. Identify bootloader and flash boot mode, initialize external RAM, and capture the bootloader memory test/boot log.
3. Configure the Blackfin kernel/toolchain, memory map, Ethernet interface and IRQ/DMA resources; boot to shell.
4. Bring up SLIC control (identification/status, reset and events) independently of the audio datapath.
5. Validate SPORT and DMA data with known samples, then integrate the telephony channel abstraction.
6. Verify one local analog-to-IP call or loopback, then expand channel count and observe timing, resource usage and failures.

The IP04/IP08 schematics describe a serial flash / NAND boot arrangement as a reference; the BF531 circuit materials instead include parallel NOR flash identifiers. Neither is proof of the final board boot method.

The VisualDSP++ 5.0 compiler manual was reviewed for interrupt context, memory sections and MMR access. It is **not evidence** that VisualDSP++ was used to build uClinux; recover the actual Blackfin Linux cross-toolchain and build commands from the original project before documenting them.
