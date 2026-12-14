#!/usr/bin/env bash
set -euo pipefail
SUDO=$(command -v sudo || true)
$SUDO apt-get update
$SUDO apt-get install -y curl build-essential cmake protobuf-compiler clang libclang-dev lld
command -v rustup || curl -sSf https://sh.rustup.rs | sh -s -- -y --default-toolchain none
[ -f "$HOME/.cargo/env" ] && source "$HOME/.cargo/env"

main() {
  cargo build --release --locked -p deno -p denort -p test_server --bin deno --bin denort --bin test_server
}
extras() {
  cargo build --release --locked -p denort_desktop
  cargo build --release --locked -p denort -p denort_desktop --no-default-features --features quickjs
}
both() { main; extras; }

time "${1:-both}"
