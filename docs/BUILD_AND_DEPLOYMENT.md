# Build and Deployment

Board support and deployment artifacts are not yet verified. This is a planning document, not a flashing recipe.

## Sprint 1 Investigation

- Record host OS and Buildroot dependencies.
- Pin Buildroot and external-tree revisions.
- Confirm DK1 support, not merely support for another STM32 board.
- Identify kernel, U-Boot, device tree and SD-image artifacts.
- Record serial-console settings and boot procedure.

## Build Procedure

Add exact commands only after compatibility is confirmed:

```sh
make <project-defconfig>
make
```

Record build output, source revisions and generated artifact paths. Replace placeholders before using this guide as a deployment procedure.

## Deployment

Before writing an SD card, identify and verify the target device and official boot layout. Document image files, partition setup, boot switches and recovery steps only after board testing.

## Evidence

Record date, revisions, configuration, command, result and log/artifact links. A successful build does not prove a successful boot.
