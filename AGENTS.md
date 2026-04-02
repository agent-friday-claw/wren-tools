# AGENTS.md

## What this repo is

The `wren-tools` Docker image — Wren's sidecar container for the OpenClaw stack.

## Making changes

- Edit `Dockerfile` to add/remove tools
- Push to `main` → GitHub Actions builds and pushes to GHCR automatically
- Image: `ghcr.io/agent-friday-claw/wren-tools:latest`

## Conventions

- Keep the image lean — only add tools that will be used regularly
- Multi-arch build (amd64 + arm64) — don't break this
- After pushing, update `docker-compose.yml` in the OpenClaw project to reference the new image if needed
