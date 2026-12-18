# 11 — Student projects and mentoring

[Teaching overview](../)

A team should be able to reproduce its demonstration and explain why the design works. The following review format connects each student's contribution to a testable requirement.

## Review milestones

| Review | Team deliverable | Question for each contributor |
|---|---|---|
| Proposal | Block diagram, interfaces, owners and acceptance tests | What observable result would show that your block is wrong? |
| Design | Interface timing and a working unit test | Which assumption does the adjacent block rely on? |
| Integration | Versioned build and one documented failure | How did you isolate the first incorrect signal or message? |
| Final demonstration | Reproduction steps, evidence and known limitations | Can another team member repeat your test from a clean workspace? |

## Suggested assessment

| Criterion | Points | Evidence |
|---|---:|---|
| Requirements and partitioning | 20 | Measurable targets and clear interfaces |
| Implementation | 25 | Traceable individual contributions and readable code |
| Verification | 25 | Expected results, boundary cases and regression checks |
| Debugging | 15 | A failing trace, root cause and retest |
| Demonstration and explanation | 15 | Reproducible release and individual technical discussion |

## Example review task

Use the [EZ-ZYNQ7 pattern switch](../../projects/03-ez-zynq7-labs/experiments.md#lab-09). One student owns the AXI register interface, another owns the pixel logic and a third checks the frame boundary. Ask the team to issue a request halfway through a frame and explain the trace together. A photograph of a stable display alone cannot prove when the pattern changed.

Keep student names, grades, private submissions and identifiable recordings out of the public portfolio. Publish student work only with permission.
