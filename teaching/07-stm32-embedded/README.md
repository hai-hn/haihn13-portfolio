# 07 — STM32 Embedded Systems

[Teaching overview](../) · [Project assessment](../11-student-projects/)

## What happens to periodic sampling when UART output slows down?

Use the [NUCLEO-H743ZI2](../../development-boards/stm32/) as a reference target. Plan a timer-driven sample counter and a bounded queue. Keep serial formatting outside the interrupt handler.

## Suggested exercise

Run the producer at a fixed interval and deliberately slow the consumer. Choose and document a queue-full policy. Record sequence numbers and count discarded samples.

## What to submit

Provide a timing trace and reconcile produced, transmitted, queued and discarded samples at a consistent snapshot. Explain how to distinguish queue overflow from timer jitter.
