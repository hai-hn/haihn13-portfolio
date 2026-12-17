# Lab 1 — MicroBlaze system design and LCD bring-up

[Workshop sources](../../slides/) · [Hardware map](../../hardware/) · [Lab 2](../02-custom-ip-integration/)

The Avnet exercise uses Xilinx ISE 8.1i SP2 and EDK 8.1 SP1 or later service packs. Use the original workshop IP and board files in a compatible legacy installation.

1. Select the Spartan-3E Starter Board in Base System Builder. Use the workshop's 50 MHz processor and bus clocks. Map the reset vector to local BRAM at address zero.
2. Enable GPIO for the LEDs and DIP switches. Set UARTLite to 19200 baud and use an 8N1 terminal without flow control.
3. Build and run the generated memory and peripheral tests separately. Capture console output before adding custom IP.
4. Add the OPB LCD controller and its driver. Regenerate the standalone BSP and check the generated LCD base address against the hardware design.
5. Build the workshop application `Lab1.c`, associate the ELF with MicroBlaze and update BRAM initialization. After programming the board, check both LCD rows and the serial output.

If serial output works but the LCD stays blank, check the LCD address, driver initialization and pin constraints before changing the processor configuration.
