# AESD Final Project

A reproducible, limited-scope Buildroot project for the **STM32MP157D-DK1**. It integrates AESD course work covering a Linux character device and a POSIX TCP server into a small end-to-end embedded Linux system.

## Wiki and Documentation

- [Project Overview](https://github.com/salah-dex/aesd-final-project/wiki/Project-Overview)
- [Development Schedule](https://github.com/salah-dex/aesd-final-project/wiki/Project-Schedule)
- [Build and Deployment](https://github.com/salah-dex/aesd-final-project/wiki/Build-and-Deployment)
- [Testing](https://github.com/salah-dex/aesd-final-project/wiki/Testing)

Versioned copies are maintained in [`docs/`](docs/).

## Project at a Glance

- **Target:** STM32MP157D-DK1
- **Build system:** Buildroot
- **Base candidate:** [Bootlin buildroot-external-st](https://github.com/bootlin/buildroot-external-st)
- **Application:** TCP server communicating with `/dev/aesdchar`
- **Kernel component:** AESD circular-buffer character driver
- **Effort:** Three weekly sprints, 12 hours each (36 hours total)

## Repository Structure

```text

```

## Status

The repository is in Sprint 1: platform feasibility. Board support and Buildroot compatibility must be verified before an image or hardware boot is described as complete.

## Definition of Done

A task is complete when acceptance criteria are checked, verification evidence is recorded, documentation is updated, and blockers or limitations are explicit.
