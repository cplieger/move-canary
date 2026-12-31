#!/usr/bin/env bash
# Starts each image of this repository. The CI has built them.
set -euo pipefail
docker run --rm move-canary-three:test cat /one /two /three
