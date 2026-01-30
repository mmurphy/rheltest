#!/bin/bash
podman run -it --rm -v $(pwd):/workspace --user $(id -u):$(id -g) rhel-dev
