recommend a dedicated Docker build environment rather than installing Buildroot dependencies directly on your workstation.

**Host machine**

Git, Docker, editor, serial terminal

**Build container**

Pinned Ubuntu base + compiler/build dependencies

Buildroot source

Bootlin external tree

AESD external tree and components

Build commands and cross-compilation run here

**Build artifacts**

SD-card image, kernel, bootloader, root filesystem, logs and SDK

The container should provide:

- A pinned Ubuntu base image (Ubuntu 22.04 is a reasonable starting point).
- Buildroot host dependencies: GCC/G++, Make, Git, Bash, patch, `bc`, `cpio`, `rsync`, `file`, `unzip`, `wget`, compression utilities and other required packages.
- Python and any utilities required by our scripts and tests.
- A non-root build user, ideally matching the host UID/GID to avoid file-permission problems.

Buildroot's own documentation lists the core host dependencies, and Bootlin provides a corresponding Debian/Ubuntu installation list.

### **Important Docker design choices**

1. **Keep source code on the host.** Mount the project directory into the container.
2. **Persist downloads.** Use a persistent directory or Docker volume for Buildroot's download cache (`BR2_DL_DIR`).
3. **Persist build output when useful.** Avoid rebuilding everything after every container invocation.
4. **Do not run the container privileged by default.** Building does not require direct access to the board or SD card.
5. **Keep flashing outside the build container initially.** Flashing requires access to a physical block device and should be a separate, explicit operation.

This separation will let us use the same Docker image locally and in CI.