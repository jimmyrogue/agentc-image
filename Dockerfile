# syntax=docker/dockerfile:1
FROM ghcr.io/laosb/claudec:latest

LABEL org.opencontainers.image.source="https://github.com/jimmyrogue/agentc-image"
LABEL org.opencontainers.image.description="Full-featured Linux cloud dev workstation image for agentc (Claude Code, Codex, AGY)"

ENV DEBIAN_FRONTEND=noninteractive \
    LANG=en_US.UTF-8 \
    LC_ALL=en_US.UTF-8 \
    LANGUAGE=en_US:en \
    TZ=America/Los_Angeles \
    EDITOR=vim \
    VISUAL=vim \
    PAGER=less

# Cloud Linux dev server baseline: shell/tmux, search/archive, process/network
# diagnostics, C/C++ build toolchains & headers, Python, SQLite, media & PDF tools.
RUN apt-get update && apt-get install -y --no-install-recommends \
    locales tzdata \
    zsh tmux screen bash-completion less vim nano \
    ripgrep fd-find bat fzf tree file patch rsync \
    zip p7zip-full xz-utils zstd bzip2 git-lfs \
    procps htop lsof psmisc strace bc gawk bsdextrautils \
    iproute2 dnsutils netcat-openbsd socat iputils-ping traceroute net-tools openssl \
    shellcheck \
    build-essential pkg-config cmake ninja-build autoconf automake libtool \
    libssl-dev libffi-dev zlib1g-dev libsqlite3-dev libyaml-dev \
    python3 python3-dev python3-venv python3-pip sqlite3 \
    ffmpeg imagemagick poppler-utils \
  && sed -i 's/^# *\(en_US.UTF-8\)/\1/' /etc/locale.gen \
  && locale-gen en_US.UTF-8 \
  && ln -sf /usr/bin/fdfind /usr/local/bin/fd \
  && ln -sf /usr/bin/batcat /usr/local/bin/bat \
  && git lfs install --system \
  && rm -rf /var/lib/apt/lists/*

# Node.js 24 LTS + pnpm + yarn (satisfies context-mode >=24.15.0 & claude-acp)
RUN curl -fsSL https://deb.nodesource.com/setup_24.x | bash - \
  && apt-get install -y --no-install-recommends nodejs \
  && npm install -g --no-fund --no-audit pnpm yarn \
  && rm -rf /var/lib/apt/lists/*

# Bun runtime (pre-installed for Claude Code plugins & fast JS/TS execution)
RUN curl -fsSL https://bun.sh/install | BUN_INSTALL=/usr/local bash \
  && chmod a+rx /usr/local/bin/bun /usr/local/bin/bunx

# GitHub CLI (gh)
RUN mkdir -p -m 755 /etc/apt/keyrings \
  && curl -fsSL https://cli.github.com/packages/githubcli-archive-keyring.gpg \
     | tee /etc/apt/keyrings/githubcli-archive-keyring.gpg >/dev/null \
  && chmod go+r /etc/apt/keyrings/githubcli-archive-keyring.gpg \
  && echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/githubcli-archive-keyring.gpg] https://cli.github.com/packages stable main" \
     | tee /etc/apt/sources.list.d/github-cli.list >/dev/null \
  && apt-get update \
  && apt-get install -y --no-install-recommends gh \
  && rm -rf /var/lib/apt/lists/*

# uv / uvx (fast Python package & virtualenv manager)
RUN curl -LsSf https://astral.sh/uv/install.sh \
    | env UV_INSTALL_DIR=/usr/local/bin sh \
  && chmod a+rx /usr/local/bin/uv /usr/local/bin/uvx

# yq (YAML/JSON/TOML CLI processor)
RUN ARCH="$(dpkg --print-architecture)" \
  && curl -fsSL "https://github.com/mikefarah/yq/releases/latest/download/yq_linux_${ARCH}" -o /usr/local/bin/yq \
  && chmod a+rx /usr/local/bin/yq
