# syntax=docker/dockerfile:1.7

FROM mcr.microsoft.com/devcontainers/base:ubuntu-24.04

ARG USERNAME=vscode
ARG DEBIAN_FRONTEND=noninteractive

SHELL ["/bin/bash", "-o", "pipefail", "-c"]

RUN apt-get update \
    && apt-get install -y --no-install-recommends \
        apt-transport-https \
        build-essential \
        ca-certificates \
        cmake \
        curl \
        direnv \
        dnsutils \
        fd-find \
        file \
        fzf \
        git \
        git-lfs \
        gnupg \
        htop \
        iputils-ping \
        jq \
        less \
        locales \
        lsb-release \
        lsof \
        make \
        nano \
        netcat-openbsd \
        ninja-build \
        nodejs \
        npm \
        openssh-client \
        pipx \
        pkg-config \
        postgresql-client \
        procps \
        python3 \
        python3-pip \
        python3-venv \
        redis-tools \
        ripgrep \
        shellcheck \
        sqlite3 \
        strace \
        sudo \
        tmux \
        tzdata \
        unzip \
        vim \
        wget \
        xz-utils \
        zip \
        zsh \
    && ln -sf /usr/bin/fdfind /usr/local/bin/fd \
    && locale-gen en_US.UTF-8 pt_BR.UTF-8 \
    && git lfs install --system \
    && npm install -g corepack \
    && corepack enable \
    && mkdir -p /workspaces \
    && chown -R "${USERNAME}:${USERNAME}" /workspaces \
    && rm -rf /var/lib/apt/lists/*

# Docker CLI only. This talks to Docker Desktop when the optional socket
# compose overlay is enabled; it does not start a Docker daemon in the devbox.
RUN install -m 0755 -d /etc/apt/keyrings \
    && curl -fsSL https://download.docker.com/linux/ubuntu/gpg \
        | gpg --dearmor -o /etc/apt/keyrings/docker.gpg \
    && chmod a+r /etc/apt/keyrings/docker.gpg \
    && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu noble stable" \
        > /etc/apt/sources.list.d/docker.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends \
        docker-buildx-plugin \
        docker-ce-cli \
        docker-compose-plugin \
    && rm -rf /var/lib/apt/lists/*

USER ${USERNAME}

ENV LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    PIPX_HOME=/home/${USERNAME}/.local/pipx \
    PIPX_BIN_DIR=/home/${USERNAME}/.local/bin \
    PATH=/home/${USERNAME}/.local/bin:${PATH} \
    SHELL=/usr/bin/zsh \
    EDITOR=vim

WORKDIR /workspaces

RUN pipx ensurepath \
    && git config --global init.defaultBranch main \
    && git config --global core.autocrlf input \
    && { \
        echo ''; \
        echo 'export PATH="$HOME/.local/bin:$PATH"'; \
        echo '[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"'; \
        echo 'eval "$(direnv hook zsh)"'; \
    } >> "/home/${USERNAME}/.zshrc"

CMD ["sleep", "infinity"]
