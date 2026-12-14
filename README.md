# agentc-image

Full-featured Linux cloud development workstation image (`linux/arm64`) for [agentc](https://github.com/jimmyrogue/agentc), built on top of `ghcr.io/laosb/claudec:latest`.

Designed to behave like a standard AWS/GCP Linux dev server out of the box, with all common runtimes and CLI tools expected by Claude Code, Codex, AGY, and ACP agents.

## Included tools

- **Base (from `claudec:latest`)**: `git`, `curl`, `wget`, `openssh-client`, `gnupg`, `ca-certificates`, `sudo`, `jq`, `unzip`, `tzdata`, `en_US.UTF-8`
- **JS / TS runtimes**: `node` (24 LTS), `npm`, `pnpm`, `yarn`, `bun` (`bunx`)
- **Python toolchain**: `python3`, `python3-dev`, `python3-venv`, `python3-pip`, `uv` (`uvx`)
- **Search, Git & file utilities**: `ripgrep` (`rg`), `fd` (`fd-find`), `bat`, `fzf`, `yq`, `gh`, `git-lfs`, `tree`, `file`, `patch`, `rsync`, `zip`, `7z`, `zstd`, `xz`, `bzip2`
- **Shell & server diagnostics**: `zsh`, `tmux`, `screen`, `vim`, `nano`, `less`, `htop`, `procps`, `lsof`, `psmisc`, `strace`, `iproute2`, `dnsutils` (`dig`), `netcat`, `socat`, `ping`, `traceroute`, `net-tools`, `openssl`, `shellcheck`, `bc`, `gawk`
- **Native build toolchain & headers**: `build-essential`, `pkg-config`, `cmake`, `ninja`, `autoconf`, `automake`, `libtool`, `libssl-dev`, `libffi-dev`, `zlib1g-dev`, `libsqlite3-dev`, `libyaml-dev`
- **Data, media & PDF**: `sqlite3`, `ffmpeg` (`ffprobe`), `imagemagick`, `poppler-utils` (`pdftotext`, `pdftoppm`, `pdfinfo`)

> Note: Agent CLIs (`claude`, `codex`, `agy`, `claude-agent-acp`) remain installed in each profile's persistent `$HOME` via `agentc` configurations so they can self-update independently of the read-only rootfs.

## Usage

In your project's `.agentc/settings.json`:

```json
{
  "agent": {
    "image": "ghcr.io/jimmyrogue/agentc-dev:latest"
  }
}
```

Or on the command line:

```sh
agentc run -i ghcr.io/jimmyrogue/agentc-dev:latest
```

## Refreshing after an image update

After pushing a `Dockerfile` change and waiting for the GitHub Actions workflow to finish:

```sh
agentc images rm ghcr.io/jimmyrogue/agentc-dev:latest
```

The next `agentc run` will pull the updated image automatically.
