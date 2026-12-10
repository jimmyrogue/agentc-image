# agentc-image

Personal extended container image for [agentc](https://github.com/laosb/agentc) on Apple Silicon (`linux/arm64`), built on top of `ghcr.io/laosb/claudec:latest`.

## Included extras

- Python toolchain: `python3`, `python3-venv`, `python3-pip`, `uv`
- JavaScript toolchain: `node` (22 LTS), `npm`, `pnpm`
- GitHub CLI: `gh`
- Media & image tools: `ffmpeg` (with `ffprobe`), `imagemagick`
- CLI & build utilities: `file`, `tree`, `sqlite3`, `fd` (`fd-find`), `build-essential`, `pkg-config`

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
