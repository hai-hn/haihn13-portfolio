# MicroBlaze workshop hardware

[Project overview](../) · [Source notes](../slides/)

The Lab 2 solution targets XC3S500E-FG320-4. The EDK 8.1.01 hardware description selects MicroBlaze 4.00.a with debug enabled and the FPU disabled. The software specification selects the standalone BSP and RS232_DCE for standard input and output.

```mermaid
flowchart TD
    CPU[MicroBlaze 4.00.a] -->|ILMB| I[Instruction BRAM controller]
    CPU -->|DLMB| D[Data BRAM controller]
    I --> B[Shared 32 KiB BRAM]
    D --> B
    CPU -->|IOPB and DOPB| O[OPB v2.0]
    O --> P[UARTLite and GPIO]
    O --> T[Timers and interrupt controller]
    O --> L[LCD controller]
    O --> M[Custom memory controller]
    M --> RAM[mem_block]
    O --> DBG[Debug module]
```

## Address map

Reconstructed from the Lab 2 solution files `system.mhs` and `system.log`. The local instruction and data paths reach the same memory. The OPB ranges describe decoded windows, not installed storage capacity.

| Device | Base | End inclusive |
|---|---|---|
| Local BRAM | 0x00000000 | 0x00007FFF |
| LEDs | 0x40000000 | 0x4000FFFF |
| DIP switches | 0x40020000 | 0x4002FFFF |
| RS232_DCE | 0x40600000 | 0x4060FFFF |
| Interrupt controller | 0x41200000 | 0x4120FFFF |
| Debug module | 0x41400000 | 0x4140FFFF |
| Timer 1 | 0x41C00000 | 0x41C0FFFF |
| Timer 2 | 0x41C20000 | 0x41C2FFFF |
| Custom memory controller | 0x74000000 | 0x7400FFFF |
| LCD controller | 0x7D800000 | 0x7D80FFFF |

The build log records Data2Mem inserting the Lab 2 executable into local BRAM. This is a separate boot path from the uClinux project.
