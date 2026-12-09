# AESD Final Project

A small, reproducible Buildroot-based embedded Linux project for the **STM32MP157D-DK1**. The project reuses AESD course work to connect a TCP server with a Linux character device driver.

## Project Wiki

- [Project overview](https://github.com/salah-dex/aesd-final-project/wiki/Project-Overview)
- [Development schedule](https://github.com/salah-dex/aesd-final-project/wiki/Development-Schedule)
- [Build and deployment notes](https://github.com/salah-dex/aesd-final-project/wiki/Build-and-Deployment)
- [Testing plan](https://github.com/salah-dex/aesd-final-project/wiki/Testing)

Repository copies of these documents are in [`docs/`](docs/), so the content is versioned alongside the code.

## Project at a Glance

- **Target:** STM32MP157D-DK1 (Cortex-A7 running Linux)
- **Base:** [Bootlin Buildroot External ST](https://github.com/bootlin/buildroot-external-st)
- **Scope:** one working TCP-to-character-device data path, a minimal reproducible build/deployment guide, and documented validation
- **Plan:** three weekly sprints, **6 hours per sprint / 18 hours total**

## Repository Structure

```text
.
├── buildroot/configs/            # Project defconfig (once verified)
├── external/                     # Buildroot external tree and packages
│   └── package/
│       ├── aesdchar/
│       └── aesdsocket/
├── kernel/aesdchar/              # Character device source/adaptation
├── application/aesdsocket/       # TCP server source/adaptation
├── rootfs-overlay/etc/init.d/    # Target startup integration
├── board/stm32mp157d-dk1/        # Board-specific files and image steps
├── tests/                        # Host and target validation scripts
├── docs/                         # Versioned copies of project documentation
└── README.md
```

The folders are scaffolding until populated and tested; their presence does not indicate that a build or hardware validation has succeeded.

## Source Dependencies

The Bootlin ST external tree is the compatibility starting point. Buildroot and other upstream/course sources should be pinned to known revisions after board and release compatibility are checked. Do not copy an unverified defconfig or assume every ST board configuration supports this exact DK1 variant.

## Definition of Done

A task is done when its acceptance criteria are met, its verification result is recorded, and any remaining blockers are explicit. Hardware-dependent work is not complete based on a successful compile alone.

## Current Status

Sprint 1 planning is scoped to six hours. Board compatibility and physical-board access are risks to validate early. See the [schedule](https://github.com/salah-dex/aesd-final-project/wiki/Development-Schedule) for sprint tasks and estimates.
