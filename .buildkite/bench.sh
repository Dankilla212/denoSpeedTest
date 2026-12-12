#!/usr/bin/env bash
set -euo pipefail
SUDO=$(command -v sudo || true)
$SUDO apt-get update
$SUDO apt-get install -y curl build-essential cmake protobuf-compiler clang libclang-dev lld
command -v rustup || curl -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain none
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"
time cargo build --locked
