# Build and Deployment Notes

The board configuration and deployment flow are not yet verified. Do not treat this document as a ready-to-run flashing recipe until Sprint 1 confirms the selected Bootlin/Buildroot revisions and artifact layout.

## Before Building

1. Record the host OS and required Buildroot host packages.
2. Pin the Buildroot and external-tree revisions.
3. Confirm that the selected defconfig/device tree supports the STM32MP157D-DK1, not merely a related STM32 board.
4. Record available disk space and expected build duration.

## Build Procedure

Once the compatible configuration has been confirmed, add exact commands here, including external-tree selection, defconfig, build command and artifact locations. Keep the commands aligned with the committed revision/configuration.

## Deployment and Serial Console

Document the verified SD-card layout, boot switches/jumpers, serial-console settings and recovery steps only after checking against the board documentation and successfully testing them. Never write an image to a host disk without confirming the target device.

## Validation Record

For each successful build or deployment, record date, source revisions, configuration, command, result and relevant log/artifact references. A successful build alone does not demonstrate a successful board boot.
