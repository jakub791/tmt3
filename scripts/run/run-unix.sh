#!/usr/bin/env bash
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.."

case $(uname -s) in
    Linux) platform=linux ;;
    Darwin) platform=darwin ;;
    *) fail 'Unsupported platform! Windows users should use run-windows.bat.' ;;
esac

case $(uname -m) in
    x86_64) architecture=amd64 ;;
    arm64|aarch64) architecture=arm64 ;;
    *) fail 'The runtime supports only x86_64 and ARM64 processors.' ;;
esac

runtime="tmt/runtime/tmt-runtime-$platform-$architecture"
[[ -f $runtime ]] || fail 'Make sure you clone all submodules first!'

"$runtime" -dir "$PWD"