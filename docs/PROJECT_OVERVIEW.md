# AESD Final Project — Project Overview

## Purpose

Build and validate a focused embedded Linux system for the **STM32MP157D-DK1** using Buildroot. The project brings together course work on embedded C, Linux character devices, POSIX networking and Buildroot integration.

A remote TCP client sends data to a userspace server on the board. The server stores and retrieves data through `/dev/aesdchar`, backed by the AESD character driver's circular buffer.

## Scope for the 18-Hour Project

The project is intentionally limited to a demonstrable end-to-end milestone:

1. Identify a viable Buildroot/external-tree configuration for the board and record exact revisions.
2. Produce a repeatable Buildroot configuration and build attempt.
3. Integrate the AESD driver and TCP server to the extent supported by available hardware and build time.
4. Verify the driver and network data path using the board if available; otherwise clearly label host/QEMU checks as substitutes, not hardware validation.
5. Document exact setup, build, deployment and test steps, including known limitations.

Optional features such as sophisticated multi-client behavior, broad test automation and extensive reliability hardening are out of scope unless the core path is complete early.

## Target Platform

| Item | Target |
|---|---|
| Board | STM32MP157D-DK1 |
| SoC | STM32MP157D |
| Linux processor | ARM Cortex-A7 |
| Cortex-M4 | Outside this initial project scope |
| Interfaces | Ethernet, SD card, serial console, USB |

## Architecture and Data Flow

```mermaid
flowchart LR
    Client[Remote TCP client] <-->|TCP/IP| Network[Linux network stack]
    Network <--> Server[AESD TCP server]
    Server <-->|read/write| Device[/dev/aesdchar]
    Device <--> Driver[AESD character driver]
    Driver <--> Buffer[Circular buffer]
```

1. A client connects to the server.
2. The server receives client data.
3. The server writes data to the character device.
4. The driver stores data in its synchronized circular buffer.
5. The server reads the required stored data and returns a response according to the agreed application behavior.

TCP is a byte stream, so protocol message boundaries and any newline-based behavior must be confirmed against the reused course implementation rather than assumed.

## Components

| Component | Role |
|---|---|
| Buildroot | Produces the configured target system and root filesystem |
| Bootlin external ST tree | Candidate starting point for ST platform support; compatibility must be confirmed |
| AESD character device | Provides circular-buffer storage through a Linux device interface |
| AESD TCP server | Provides the remote TCP interface and uses the device |
| Tests and documentation | Make build and runtime results repeatable and auditable |

## Reuse and Dependencies

Planned course material: the `aesdchar` driver, `aesdsocket` server, and Buildroot external/package integration. The repository should document the source assignment/revision and any modifications. The initial external-tree reference is [Bootlin buildroot-external-st](https://github.com/bootlin/buildroot-external-st).

Buildroot, external-tree, kernel and bootloader revisions must be pinned only after compatibility investigation. No board image or hardware support should be described as verified until actually built and booted.

## Deliverables

- A public source repository with a reproducible project configuration.
- An integrated driver and TCP server or a written, evidence-based blocker if board support prevents integration within scope.
- Build, deployment and test instructions.
- Recorded build/runtime evidence and explicit known limitations.
- Sprint issues and project tracking kept current.

## Schedule and Status

The plan is three weekly sprints, each capped at six hours (**18 hours total**). See the [Development Schedule](https://github.com/salah-dex/aesd-final-project/wiki/Development-Schedule). The current phase is Sprint 1 planning; no hardware bring-up or integration is claimed complete.

## Definition of Done

A task is complete when its acceptance criteria are checked, verification output or evidence is captured, documentation is updated, and unresolved limitations/blockers are recorded. Code written without verification is not sufficient for hardware-dependent tasks.
