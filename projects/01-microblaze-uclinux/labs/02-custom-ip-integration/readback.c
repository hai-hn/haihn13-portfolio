/* Independent Lab 2 readback exercise. Only use with an empty scratch block. */
#include <stdint.h>
#ifdef HOST_TEST
#include <stdio.h>
static volatile uint32_t scratch[16];
#define BASE scratch
#define PRINT printf
#else
#include "xparameters.h"
#include "xil_printf.h"
#if !defined(XPAR_OPB_MEM_CONTROLLER_0_AR0_BASEADDR) || XPAR_OPB_MEM_CONTROLLER_0_AR0_BASEADDR != 0x74000000
#error Check the Lab 2 memory map before running this destructive test
#endif
#define BASE ((volatile uint32_t *)XPAR_OPB_MEM_CONTROLLER_0_AR0_BASEADDR)
#define PRINT xil_printf
#endif

int main(void)
{
    unsigned i, errors = 0;
    volatile uint32_t *mem = BASE;
    for (i = 0; i < 16; ++i)
        mem[i] = 0xA5A50000u ^ i;
#if defined(HOST_TEST) && defined(INJECT_ERROR)
    scratch[5] ^= 1u;
#endif
    for (i = 0; i < 16; ++i) {
        uint32_t expected = 0xA5A50000u ^ i;
        uint32_t actual = mem[i];
        if (actual != expected) {
            PRINT("word %d expected %x got %x\r\n", (int)i,
                  (unsigned)expected, (unsigned)actual);
            ++errors;
        }
    }
    PRINT("16 words, %d mismatches\r\n", (int)errors);
    return errors ? 1 : 0;
}
