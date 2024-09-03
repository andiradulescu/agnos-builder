#!/bin/bash
set -e

DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" >/dev/null && pwd)"
cd $DIR

USERSPACE_DIR=$DIR/userspace
UV_OPENPILOT_DIR=$USERSPACE_DIR/openpilot

ARCH=$(uname -m)

# Setup qemu multiarch
if [ "$ARCH" = "x86_64" ]; then
  echo "Registering qemu-user-static"
  docker run --rm --privileged multiarch/qemu-user-static --reset -p yes > /dev/null
  export DOCKER_DEFAULT_PLATFORM=linux/arm64
fi

echo "Building agnos-meta-builder-arm64 docker image"
docker build -f Dockerfile.builder -t agnos-meta-builder-arm64 $DIR
echo "Starting agnos-meta-builder-arm64 container"
echo $USERSPACE_DIR
CONTAINER_ID=$(docker run -d -v $DIR:$DIR -v $UV_OPENPILOT_DIR:/tmp/uv/openpilot -w $USERSPACE_DIR agnos-meta-builder-arm64)

trap "echo \"Cleaning up container:\"; \
docker container rm -f $CONTAINER_ID" EXIT

exec() {
  docker exec $CONTAINER_ID "$@"
}

# exec uv lock --upgrade

# exec bash -c "curl -LsSf https://astral.sh/uv/install.sh | sh"

# exec bash -c "source \$HOME/.cargo/env; uv python install 3.12"

# exec bash -c "source \$HOME/.cargo/env; which python3; python3 -V"
exec python3 -V

# exec bash -c "uv pip3 install meson ninja"

exec bash -c "uv venv"

exec bash -c "uv pip install meson ninja"

exec bash -c "RUST_BACKTRACE=1 uv sync"

# exec bash -c "source .venv/bin/activate"
# exec bash -c "RUST_BACKTRACE=1 uv pip sync pyproject.toml"

# DEPS_DIR="$DIR/../userspace/openpilot"
# TMP_DIR=/tmp/uv/openpilot
# mkdir -p $TMP_DIR

# # curl -sS https://raw.githubusercontent.com/commaai/openpilot/master/pyproject.toml -o $TMP_DIR/pyproject.toml
# # curl -sS https://raw.githubusercontent.com/commaai/openpilot/master/uv.lock -o $TMP_DIR/uv.lock

# cp $DEPS_DIR/pyproject.toml $TMP_DIR
# cp $DEPS_DIR/uv.lock $TMP_DIR

# # uv venv
# uv lock
# # uv pip install .
# # rm -rf .venv
