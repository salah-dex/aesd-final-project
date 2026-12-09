# AESD Final Project — Project Overview

## Project Description

This project develops and integrates a complete embedded Linux system for the **STM32MP157D-DK1** using Buildroot. It consolidates previous AESD assignments into a reproducible application that combines POSIX TCP networking with a custom Linux character device driver.

A remote client communicates with the board over Ethernet. The AESD TCP server receives data and exchanges it with a kernel character device that stores data in a circular buffer.

## Goals

1. Configure a customized Buildroot system for the target board.
2. Integrate a Linux character device implementing a circular buffer.
3. Integrate a multithreaded TCP server.
4. Establish communication between userspace and kernel space through `/dev/aesdchar`.
5. Package the application and kernel module in the generated image.
6. Test hardware bring-up, networking, concurrency and error handling.
7. Document reproducible build, deployment and validation procedures.

## Target Hardware

| Item | Description |
|---|---|
| Board | STM32MP157D-DK1 |
| SoC | STM32MP157D |
| Application processor | ARM Cortex-A7 |
| Real-time processor | ARM Cortex-M4 (out of initial scope) |
| Interfaces | Ethernet, USB, SD card, serial console |

## System Architecture

```mermaid
flowchart LR
    Client[Remote TCP Client]
    Ethernet[Ethernet Interface]

    subgraph Board[STM32MP157D-DK1]
        subgraph Linux[Embedded Linux on Cortex-A7]
            Server[AESD TCP Server]
            Driver[AESD Character Device]
            Buffer[Circular Buffer]
            Network[TCP/IP Network Stack]
        end
    end

    Client <-->|TCP/IP| Ethernet
    Ethernet <--> Network
    Network <--> Server
    Server <-->|read/write| Driver
    Driver <--> Buffer
```

## Data Flow

1. A client establishes a TCP connection.
2. The server accepts and processes the connection.
3. Incoming data is written to `/dev/aesdchar`.
4. The character driver stores the data in a synchronized circular buffer.
5. Stored data is retrieved through the character device where required by the protocol.
6. The server sends the corresponding response to the client.

## Main Components

| Component | Responsibility |
|---|---|
| Buildroot | Generates the toolchain, kernel, bootloader and root filesystem |
| Bootlin external ST tree | Supplies STM32-specific board support and may be used as a base |
| AESD character driver | Implements `/dev/aesdchar` and circular-buffer storage |
| AESD TCP server | Accepts clients and communicates with the character device |
| Root filesystem | Packages binaries, modules, startup scripts and configuration |
| Integration tests | Validate network, driver and lifecycle behavior |

## Build System

Buildroot is the primary build system. The Bootlin **buildroot-external-st** repository is an initial compatibility candidate and may require adaptation or an updated board configuration.

The project will maintain pinned source revisions after Sprint 1 compatibility validation.

## Previous AESD Work

The implementation consolidates concepts and source material from:

- The `aesdsocket` POSIX TCP server assignment.
- The `aesdchar` Linux character device assignment.
- Buildroot external-tree, package and root-filesystem integration assignments.

Exact source mappings and adaptations will be documented during implementation.

## Deliverables

- Public source repository.
- Reproducible Buildroot external tree and defconfig.
- Integrated character driver and TCP server packages.
- Bootable image and deployment instructions.
- Character-driver and network integration tests.
- Architecture and build documentation.
- GitHub issues and project board progress.
- Demonstration evidence from the physical board.

## Development Sprints

| Sprint | Objective | Effort |
|---|---|---:|
| Sprint 1 | Buildroot Platform Bring-up | 12h |
| Sprint 2 | Driver and Application Integration | 12h |
| Sprint 3 | Testing, Reliability and Delivery | 12h |
| **Total** | | **36h** |

## Definition of Done

A task is complete only when implementation or investigation is finished, acceptance criteria are satisfied, verification is performed, critical issues are resolved or documented, and relevant repository documentation is updated.

## Development Status

**Current phase:** Sprint 1 — Buildroot Platform Bring-up.

Priority work is verifying exact board support and the compatibility of the Bootlin external tree with the STM32MP157D-DK1.
