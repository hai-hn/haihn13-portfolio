# 08 — Embedded Linux

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [MicroBlaze uClinux archive](../../projects/01-microblaze-uclinux/)

## Where did the boot process stop?

Use the [BeagleBone Black](../../development-boards/beaglebone-black/) as a reference for a serial-console exercise. Identify the bootloader, kernel startup, root filesystem mount and first user-space process in a boot log.

## Suggested exercise

Compare a normal boot log with a supplied example that ends at a root filesystem mount error. Identify the last successful stage and propose one check each for the kernel command line, storage driver and filesystem support.

## What to submit

Submit an annotated log excerpt and the next diagnostic step. Explain which observation would rule out each hypothesis. Compare the boot stages with the archived MicroBlaze project.
