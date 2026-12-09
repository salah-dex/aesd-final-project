# AESD Final Project — Development Schedule

The project consists of three 12-hour development sprints totaling approximately 36 hours.

| Sprint | Objective | Effort |
|---|---|---:|
| Sprint 1 | Buildroot Platform Bring-up | 12h |
| Sprint 2 | Driver and Application Integration | 12h |
| Sprint 3 | Testing, Reliability and Delivery | 12h |
| **Total** | | **36h** |

## Sprint 1 — Buildroot Platform Bring-up

| ID | Task | Estimate | Status |
|---|---|---:|---|
| S1-01 | Verify hardware and Buildroot external-tree compatibility | 3h | Backlog |
| S1-02 | Set up the host development environment | 1.5h | Backlog |
| S1-03 | Configure Buildroot for STM32MP157D-DK1 | 2h | Backlog |
| S1-04 | Generate the reference embedded Linux image | 2h | Backlog |
| S1-05 | Deploy and boot Linux on the target board | 2h | Backlog |
| S1-06 | Validate hardware basics and document the platform | 1.5h | Backlog |

**Goal:** Boot a reproducible generated Linux image on the physical board and document the build and deployment workflow.

## Sprint 2 — Driver and Application Integration

| ID | Task | Estimate | Status |
|---|---|---:|---|
| S2-01 | Integrate the AESD character driver | 2h | Backlog |
| S2-02 | Integrate the AESD TCP server | 2h | Backlog |
| S2-03 | Configure startup and application lifecycle | 2h | Backlog |
| S2-04 | Integrate TCP communication with `/dev/aesdchar` | 2h | Backlog |
| S2-05 | Implement initial integration tests | 4h | Backlog |

**Goal:** Run the driver and application together and validate the complete TCP-to-character-device data path.

## Sprint 3 — Testing, Reliability and Delivery

| ID | Task | Estimate | Status |
|---|---|---:|---|
| S3-01 | Validate circular-buffer edge cases | 3h | Backlog |
| S3-02 | Validate network and lifecycle behavior | 2h | Backlog |
| S3-03 | Improve error handling and reliability | 2h | Backlog |
| S3-04 | Automate tests and capture evidence | 2h | Backlog |
| S3-05 | Finalize documentation and delivery | 3h | Backlog |

**Goal:** Complete reliability validation and final course documentation, with evidence from physical hardware.

## Tracking

GitHub Issues should represent each backlog task. The project board should use:

1. Backlog
2. Ready
3. In Progress
4. In Review
5. Done
6. Blocked

Progress and actual completion dates must be updated as work proceeds.
