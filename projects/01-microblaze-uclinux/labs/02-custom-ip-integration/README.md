# Lab 2 — Custom OPB memory controller

[Hardware map](../../hardware/) · [Workshop sources](../../slides/) · [Independent C test](readback.c)

## From a CPU store to a memory write

The workshop uses the EDK peripheral wizard to create an OPB wrapper. The wrapper connects VHDL user logic to a separate memory block. The archived solution selects address bits `Bus2IP_Addr(10 to 29)` for word addressing. Read and write acknowledgements combine into `IP2Bus_Ack`. The write acknowledgement drives the memory write enable.

1. Connect the wrapper and memory block in XPS. Confirm that the controller starts at 0x74000000. Regenerate the bitstream and standalone BSP.
2. With the processor halted and the lab scratch memory unused, write a known word at the base address using XMD and read it back. Check the bus acknowledgement if the transaction stalls.
3. In GDB, stop after the write loop and inspect 16 consecutive words. A repeated value at adjacent locations suggests checking address indexing. Trace the write enable if none of the words change.

## Independent readback example

The C example overwrites the first 64 bytes of the lab scratch block. Use only with the matching standalone hardware. The host mode substitutes a local array so the comparison logic can run without EDK.

```sh
cc -std=c99 -Wall -Werror -DHOST_TEST readback.c -o check
./check
cc -std=c99 -Wall -Werror -DHOST_TEST -DINJECT_ERROR readback.c -o fault
./fault
```

The host test returned zero mismatches. Injecting a one-bit error at word 5 produced one mismatch and exit status 1. The FPGA target build and board test have not been run.
