# AESD Final Project

A reproducible Buildroot-based embedded Linux project for the **STM32MP157D-DK1**. The project integrates an AESD Linux character device and a TCP server application into a complete target image.

## Documentation

- [Project overview](docs/PROJECT_OVERVIEW.md)
- [Project schedule](docs/SCHEDULE.md)
- [Build and deployment guide](docs/BUILD_AND_DEPLOYMENT.md)
- [Testing guide](docs/TESTING.md)

## Repository Structure

```text
.
├── buildroot/
│   └── configs/                 # Project-specific Buildroot defconfigs
├── external/
│   ├── Config.in                # External tree package menu
│   ├── external.desc            # Buildroot external descriptor
│   └── package/                 # AESD Buildroot packages
│       ├── aesdchar/
│       └── aesdsocket/
├── kernel/
│   └── aesdchar/                # Character device source
├── application/
│   └── aesdsocket/              # TCP server source
├── rootfs-overlay/
│   ├── etc/init.d/              # Startup scripts
│   └── etc/fstab                # Optional target filesystem configuration
├── board/
│   └── stm32mp157d-dk1/
│       ├── patches/             # Board-specific patches
│       └── post-image.sh        # Image assembly script
├── tests/
│   ├── integration/             # Target integration tests
│   ├── unit/                    # Host-side unit tests
│   └── scripts/                 # Test automation
├── docs/
│   ├── architecture/            # Architecture diagrams and decisions
│   └── adr/                     # Architecture decision records
├── submodules/                  # Bootlin and source repositories
└── README.md
```

## Base Repositories

The project uses Bootlin's **buildroot-external-st** as the starting point for STM32 platform support:

- Buildroot: `https://github.com/buildroot/buildroot`
- Bootlin ST external tree: `https://github.com/bootlin/buildroot-external-st`

The exact versions will be pinned as Git submodules after compatibility is verified.

## Goals

1. Build a reproducible embedded Linux image for the STM32MP157D-DK1.
2. Integrate an AESD circular-buffer character device.
3. Integrate a TCP server in userspace.
4. Transfer received TCP data through `/dev/aesdchar`.
5. Document build, deployment, testing and hardware demonstration procedures.

## Status

**Current phase:** Sprint 1 — Buildroot Platform Bring-up.

The supported configurations, board compatibility and deployment artifacts are still under investigation.

## Hardware

- Board: STM32MP157D-DK1
- SoC: STM32MP157D
- CPU: ARM Cortex-A7
- Interfaces: Ethernet, USB, SD card, serial console

## License

No project license has been selected yet.
