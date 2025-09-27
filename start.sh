#!/usr/bin/env bash

BASE_PATH="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"


if ! podman image exists node-red-ffmpeg; then
    pushd docker &>/dev/null
    podman build -t node-red-ffmpeg .
    popd &>/dev/null
fi

if ! podman volume exists node-red-data; then
  podman volume create node-red-data
fi

podman run -it --rm \
    -p 1880:1880 \
    -v "node-red-data":/data/:U \
    -e NODE_RED_ENABLE_PROJECTS=true \
    --name mynodered \
    node-red-ffmpeg
