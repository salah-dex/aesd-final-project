# AESD Final Project — Development Schedule

**Cadence:** one week per sprint  
**Capacity:** 6 hours per sprint  
**Total planned effort:** 18 hours across three sprints

The plan prioritizes a small verified vertical slice. If board support, network access or hardware availability blocks progress, record the evidence and use the scheduled fallback without claiming physical validation.

## Sprint Summary

| Sprint | Weekly objective | Effort |
|---|---|---:|
| 1 | Verify the platform path and prepare a reproducible baseline | 6h |
| 2 | Build and integrate the driver and server | 6h |
| 3 | Verify the end-to-end behavior and deliver documentation | 6h |
| **Total** | | **18h** |

## Sprint 1 — Platform Feasibility (6h)

**Goal:** Decide on a defensible Buildroot path for the exact board and make the configuration/build reproducible.

| ID | Task | Estimate |
|---|---|---:|
| S1-01 | Inspect DK1 support in Bootlin external ST and record candidate defconfig, Buildroot revision, kernel/device-tree/bootloader references, and gaps | 2h |
| S1-02 | Prepare host prerequisites, clone/pin the selected source revisions, and record exact setup commands | 1h |
| S1-03 | Save a project defconfig/external-tree configuration and run configuration validation; document any blocker | 1.5h |
| S1-04 | Run one reference build or a bounded build attempt; record command, result, generated artifacts or first blocking error | 1.5h |
| **Sprint total** | | **6h** |

**Acceptance / DoD:** source revisions and candidate board support are recorded; configuration is reproducible; build result or precise blocker is documented. A physical boot is not claimed in Sprint 1.

## Sprint 2 — Minimal Component Integration (6h)

**Goal:** Make the driver and server build against the selected environment and package them, prioritizing the device path.

| ID | Task | Estimate |
|---|---|---:|
| S2-01 | Bring the AESD character driver into the project and resolve compile/API issues against the selected kernel, or document the exact blocker | 2h |
| S2-02 | Add/verify the Buildroot package recipe for the driver and confirm the module is staged in the target output | 1h |
| S2-03 | Add/verify the TCP server package recipe and build the userspace binary for the target | 1.5h |
| S2-04 | Configure startup ordering for the module/device and server; document how to manually load/start if automatic startup is not yet verified | 1.5h |
| **Sprint total** | | **6h** |

**Acceptance / DoD:** package recipes and build outcomes are committed; target artifacts are identified; driver loading and server startup instructions are documented. Do not claim runtime integration unless actually exercised.

## Sprint 3 — Vertical Slice, Tests and Handoff (6h)

**Goal:** Verify the smallest end-to-end scenario available and leave a reproducible handoff.

| ID | Task | Estimate |
|---|---|---:|
| S3-01 | Test driver open/write/read and basic buffer behavior on target or a clearly identified substitute environment | 1.5h |
| S3-02 | Run a TCP client/server smoke test and verify received data reaches the device and response path where hardware/runtime permits | 2h |
| S3-03 | Add a repeatable smoke-test script/instructions and capture logs/results; record untested edge cases | 1h |
| S3-04 | Finalize build/deployment/test documentation, known limitations, and project status; review all acceptance evidence | 1.5h |
| **Sprint total** | | **6h** |

**Acceptance / DoD:** test commands and results are recorded; any substitute environment is labeled; unresolved integration/hardware blockers and next steps are explicit; documentation matches actual status.

## GitHub Tracking

Create one issue for each S1–S3 task using the task ID as a prefix. Add labels such as `sprint-1`, `sprint-2`, `sprint-3`, `buildroot`, `kernel-driver`, `userspace`, `testing`, `documentation`, and `blocked`. Suggested board statuses: Backlog, Ready, In Progress, Blocked, Done. The estimated hours per sprint must remain at or below six.

## Risks and Scope Controls

| Risk | Response within the time budget |
|---|---|
| No exact DK1 defconfig/support in the candidate tree | Record evidence and choose the smallest documented adaptation; avoid open-ended board porting |
| Long or failing first build | Capture the first actionable error and preserve build configuration; time-box debugging |
| Kernel API mismatch in the driver | Make only necessary compatibility changes and document scope |
| No access to board during a sprint | Build/test what is feasible, identify it as non-hardware validation, and reserve hardware claims for actual boot/runtime evidence |
| 6-hour weekly limit | Stop optional hardening to protect the vertical slice and documentation |

## Review

At each week end record actual hours, completed issue IDs, evidence, blockers and carryover. Update estimates/status based on actual progress; this plan is not a report of completed work.
