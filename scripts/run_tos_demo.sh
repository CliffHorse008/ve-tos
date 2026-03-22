#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BUILD_DIR="${ROOT_DIR}/build-sdk-demo"
DEPS_LIB_DIR="${ROOT_DIR}/third_party/pkgroot/usr/lib/x86_64-linux-gnu"
DEMO_BIN="${BUILD_DIR}/build/Release/bin/object_base"

if [[ ! -x "${DEMO_BIN}" ]]; then
  echo "Demo binary not found. Run scripts/build_tos_demo.sh first." >&2
  exit 1
fi

export LD_LIBRARY_PATH="${DEPS_LIB_DIR}:${LD_LIBRARY_PATH:-}"

exec "${DEMO_BIN}"
