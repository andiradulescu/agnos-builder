#!/bin/bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"
DEPS_DIR="$DIR/openpilot"
cd $DEPS_DIR

curl -sSO https://raw.githubusercontent.com/commaai/openpilot/master/pyproject.toml
curl -sSO https://raw.githubusercontent.com/commaai/openpilot/master/uv.lock
