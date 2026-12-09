# Build and Deployment

## Prerequisites

Before the first build, verify host support for Buildroot, available storage and required Debian/Ubuntu packages.

The final commands will be recorded after the target configuration is verified.

## Source Layout

The project will use the Bootlin external ST repository as a compatibility base. Buildroot, the external tree and course source repositories will be pinned as Git submodules after compatibility checks.

## Initial Investigation

Sprint 1 must verify:

- STM32MP157D-DK1 support in the selected external tree.
- Compatible Buildroot release.
- Kernel and U-Boot configuration.
- Device-tree availability.
- SD card deployment procedure.
- Serial console settings.

## Deployment

Deployment and boot instructions will include the required bootloader, kernel, device tree, root filesystem and SD-card layout only after the generated artifacts have been verified.
