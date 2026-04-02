# wren-tools

Wren's sidecar container — a persistent toolbox for the OpenClaw agent.

## What's inside

- `curl`, `git`, `jq`, `wget`, `unzip`
- `python3`, `nodejs`, `npm`
- `gh` CLI (latest, multi-arch)

## Usage

Used as a sidecar in `docker-compose.yml`. Wren execs into it for tasks that need tools not available in the main gateway container (Docker builds, git ops, etc.).

## Image

`ghcr.io/agent-friday-claw/wren-tools:latest`

Built automatically via GitHub Actions on push to `main`. Supports `linux/amd64` and `linux/arm64`.
