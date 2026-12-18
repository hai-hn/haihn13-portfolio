# 09 — Internet of Things

[Teaching overview](../) · [Project assessment](../11-student-projects/)

## How should a device report a missing sensor reading?

Define a sample containing a device ID, sequence number, timestamp, value and validity flag. Send readings from a simulated sensor to a local MQTT subscriber.

## Suggested exercise

Inject a sensor timeout, a duplicate sequence number and a connection outage. Decide which data to buffer and when the receiver should mark a reading stale.

## What to submit

Submit a message trace and the receiver state after each fault. Demonstrate that a valid zero remains distinct from a missing value and that duplicate delivery does not inflate the sample count.
