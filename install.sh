#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source_file="$script_dir/.vimrc"
target=${VIMRC_TARGET:-"$HOME/.vimrc"}

if [[ ! -f "$source_file" ]]; then
  printf 'missing source: %s\n' "$source_file" >&2
  exit 1
fi

mkdir -p "$(dirname -- "$target")"
cp "$source_file" "$target"
printf 'installed %s\n' "$target"
