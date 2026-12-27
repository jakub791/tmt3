#!/usr/bin/env bash
set -euo pipefail

fail() { printf '%s\n' "$*" >&2; exit 1; }

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/../.."
project=$PWD
updater=tmt/updater

command -v git >/dev/null || fail 'Git is required for TMT.'

git submodule sync --quiet -- "$updater"
git submodule update --init --remote --checkout -- "$updater"

bash "$updater/update.sh" "$project"