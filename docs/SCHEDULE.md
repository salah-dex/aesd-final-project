# AESD Final Project — Development Schedule

**Cadence:** one week per sprint  
**Capacity:** 6 hours per sprint  
**Total:** 18 hours

The plan favors a verified minimal vertical slice over optional features.

## Sprint Summary

| Sprint | Objective | Effort |
|---|---|---:|
| 1 | Verify platform support and prepare a reproducible baseline | 6h |
| 2 | Integrate the driver and TCP server | 6h |
| 3 | Validate and deliver the project | 6h |
| **Total** | | **18h** |

## Sprint 1 — Platform Feasibility (6h)

**Goal:** Determine a defensible Buildroot path for the exact board.

| ID | Task | Estimate |
|---|---|---:|
| S1-01 | Check DK1 support in Bootlin external ST and record candidate defconfig, revisions, kernel/device-tree/bootloader references and gaps | 2h |
| S1-02 | Prepare host prerequisites and pin/record Buildroot and external-tree revisions | 1h |
| S1-03 | Add and validate a project defconfig/external configuration; document blockers | 1.5h |
| S1-04 | Run a time-boxed reference build and record artifacts or the first actionable blocking error | 1.5h |

**DoD:** revisions and platform support are documented, configuration is reproducible, and build status/blockers are explicit. No physical boot is claimed.

## Sprint 2 — Component Integration (6h)

**Goal:** Build/package the smallest driver and server integration.

| ID | Task | Estimate |
|---|---|---:|
| S2-01 | Adapt/build the AESD character driver against the selected kernel or document the exact blocker | 2h |
| S2-02 | Add and verify the Buildroot driver package and target module output | 1h |
| S2-03 | Add and verify the Buildroot TCP server package and target binary output | 1.5h |
| S2-04 | Document startup sequencing and add a manual load/start fallback | 1.5h |

**DoD:** package recipes/build outcomes and startup instructions are committed. Runtime integration is claimed only with evidence.

## Sprint 3 — Validation and Handoff (6h)

**Goal:** Run a minimal smoke test and finalize evidence/documentation.

| ID | Task | Estimate |
|---|---|---:|
| S3-01 | Test driver open/write/read and basic buffer behavior on target or a substitute | 1.5h |
| S3-02 | Run a one-client TCP smoke test and verify device/integration behavior where possible | 2h |
| S3-03 | Add repeatable test commands/scripts and capture logs/results | 1h |
| S3-04 | Finalize build/deployment/test documentation and project status | 1.5h |

**DoD:** test commands/results are recorded; substitute environments are labeled; blockers and future work are explicit.

## GitHub Project

Use issue IDs as prefixes, labels (`sprint-1`, `buildroot`, `kernel-driver`, `userspace`, `testing`, `documentation`, `blocked`), and statuses: Backlog, Ready, In Progress, Blocked, Done.

## Risks and Scope Controls

| Risk | Response |
|---|---|
| No exact DK1 support | Record evidence and avoid open-ended board porting |
| Long build/failing build | Capture the first actionable error and stop debugging after the time box |
| Driver API mismatch | Make only necessary compatibility changes |
| Board unavailable | Clearly label host/QEMU checks as substitutes |
| Six-hour limit | Protect the vertical slice and defer optional hardening |
