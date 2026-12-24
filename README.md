# Docker NOALBS v2

[NOALBS](https://github.com/715209/nginx-obs-automatic-low-bitrate-switching)
switches OBS scenes automatically based on the stream bitrate.

## Docker image

    ghcr.io/erazor2k/docker-noalbsv2:latest

Dated tags are published as well and can be used for rollbacks.
AMD64 only. The image was previously published on Docker Hub as
`erazor/docker-noalbsv2`.

## Installation

See `compose.yaml` for an example.

    docker compose up -d

## Configuration

Create `config.json` before the first start and mount it to
`/noalbs/config.json`. Otherwise Docker creates a directory with
that name.

## Updates

GitHub Actions rebuilds and tests the image regularly.

    docker compose pull
    docker compose up -d
