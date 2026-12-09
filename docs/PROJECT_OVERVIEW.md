# AESD Final Project — Project Overview

## Purpose

Build and validate a focused embedded Linux system for the **STM32MP157D-DK1** using Buildroot. The project reuses AESD course work on embedded C, Linux character devices, POSIX networking and Buildroot integration.

A remote TCP client sends data to a userspace server on the board. The server exchanges data with `/dev/aesdchar`, backed by the AESD character driver's circular buffer.

## Scope for the 18-Hour Project

1. Identify a viable Buildroot/external-tree path for the exact board and pin relevant revisions.
2. Produce a reproducible project configuration and bounded build attempt.
3. Integrate the AESD driver and TCP server where supported by the available build and hardware.
4. Verify the smallest end-to-end data path if the board is available.
5. Document setup, build, deployment and test steps plus known limitations.

Optional features such as broad hardening, stress testing and extensive automation are secondary to the core vertical slice.

## Target Hardware

| Item | Target |
|---|---|
| Board | STM32MP157D-DK1 |
| SoC | STM32MP157D |
| Linux processor | ARM Cortex-A7 |
| Cortex-M4 | Outside initial scope |
| Interfaces | Ethernet, SD card, serial console, USB |

## Architecture

```mermaid
flowchart LR
    Client[Remote TCP client] <-->|TCP/IP| Network[Linux network stack]
    Network <--> Server[AESD TCP server]
    Server <-->|read/write| Device[/dev/aesdchar]
    Device <--> Driver[AESD character driver]
    Driver <--> Buffer[Circular buffer]
```

## Data Flow

1. A client connects to the server.
2. The server receives client data.
3. The server writes data to the character device.
4. The driver stores data in its synchronized circular buffer.
5. The server reads the required data and returns a response according to the reused course protocol.

TCP is a byte stream, so message boundaries must be defined by the selected course implementation rather than assumed.

## Components

| Component | Responsibility |
|---|---|
| Buildroot | Generates the toolchain, kernel, bootloader and root filesystem |
| Bootlin external ST tree | Candidate ST platform support; compatibility must be confirmed |
| AESD character driver | Circular-buffer storage through `/dev/aesdchar` |
| AESD TCP server | Remote interface and character-device integration |
| Tests/documentation | Repeatable verification and an auditable status |

## Reused Course Work

- `aesdchar` character device implementation.
- `aesdsocket` TCP server implementation.
- Buildroot external-tree, package and root-filesystem concepts.

Source revisions and modifications must be documented before integration is described as complete.

## Deliverables

- Reproducible external-tree and project configuration.
- Driver and application source or recipes.
- Build and deployment instructions.
- Smoke-test procedures and recorded evidence.
- Sprint issues and project tracking.
- Explicit limitations and physical-hardware evidence if available.

## Development Schedule

Three weekly sprints, with 6 hours per sprint:

| Sprint | Objective | Effort |
|---|---|---:|
| Sprint 1 | Platform feasibility and baseline | 6h |
| Sprint 2 | Driver/server integration | 6h |
| Sprint 3 | Vertical-slice validation and delivery | 6h |
| **Total** | | **18h** |

See [Development Schedule](https://github.com/salah-dex/aesd-final-project/wiki/Development-Schedule).

## Definition of Done

A task is complete only when acceptance criteria are checked, evidence is recorded, documentation is updated, and unresolved blockers or limitations are explicit. A compile alone is insufficient for hardware tasks.
