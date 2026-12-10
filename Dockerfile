FROM ghcr.io/laosb/claudec:latest

LABEL org.opencontainers.image.source="https://github.com/jimmyrogue/agentc-image"
LABEL org.opencontainers.image.description="Personal extended development image for agentc"

ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
    python3 \
    python3-venv \
    python3-pip \
    ffmpeg \
    imagemagick \
    file \
    tree \
    sqlite3 \
    fd-find \
    build-essential \
    pkg-config \
  && ln -sf /usr/bin/fdfind /usr/local/bin/fd \
  && rm -rf /var/lib/apt/lists/*

RUN curl -LsSf https://astral.sh/uv/install.sh \
    | env UV_INSTALL_DIR=/usr/local/bin sh
