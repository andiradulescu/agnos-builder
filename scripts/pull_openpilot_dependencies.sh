#!/bin/bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"

DEPS_DIR="$DIR/../userspace/openpilot"
cd $DEPS_DIR

curl -sO https://raw.githubusercontent.com/commaai/openpilot/master/pyproject.toml
curl -sO https://raw.githubusercontent.com/commaai/openpilot/master/uv.lock
