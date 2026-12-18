# 01 — Digital Electronics

[Teaching overview](../) · [Project assessment](../11-student-projects/) · [Button and PWM lab](../../projects/03-ez-zynq7-labs/experiments.md#lab-01)

## How can one button press produce several counts?

Draw the sampled button level, a delayed copy and the counter enable. For an active-high button, fill in the four combinations of previous and current level. Only the transition from 0 to 1 should generate a rising-edge pulse.

## Suggested exercise

Compare the sampled sequences 00011100 and 00101100. Explain why a rising-edge detector counts twice in the second sequence. Add a rule requiring two consecutive samples before accepting a new level.

## What to submit

Submit the truth table and both timing diagrams. Mark exactly when the filtered count changes. Explain why a synchronizer and a debounce filter solve different problems.
