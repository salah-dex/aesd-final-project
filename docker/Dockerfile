# Base operating system
FROM ubuntu:24.04

# Avoid interactive installation prompts
ENV DEBIAN_FRONTEND=noninteractive

# Install Buildroot dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    debianutils sed make binutils build-essential gcc g++ bash \
    patch gzip bzip2 perl tar cpio unzip rsync file bc git \
    && rm -rf /var/lib/apt/lists/*

# Set default user and group IDs (can be overridden at build time)
ARG USERNAME=builduser
ARG USER_UID=1000
ARG USER_GID=1000
RUN if ! getent group ${USER_GID}; then \
        groupadd --gid ${USER_GID} ${USERNAME}; \
    fi && \
    if ! getent passwd ${USER_UID}; then \
        useradd --uid ${USER_UID} \
                --gid ${USER_GID} \
                --create-home \
                --shell /bin/bash \
                ${USERNAME}; \
    fi

# Workspace and persistent cache locations
RUN mkdir -p /workspace /cache/downloads /cache/ccache && \
    chown -R ${USER_UID}:${USER_GID} \
        /workspace /cache

# Set environment variables for Buildroot cache directories
ENV BR2_DL_DIR=/cache/downloads
ENV BR2_CCACHE_DIR=/cache/ccache


USER ${USER_UID}:${USER_GID}
WORKDIR /workspace

CMD ["/bin/bash"]