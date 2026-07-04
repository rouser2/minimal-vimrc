#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
vimrc="$repo_root/.vimrc"
settings="$repo_root/settings.toml"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

require_line() {
  grep -qxF "$1" "$vimrc" || fail "missing vimrc line: $1"
}

[[ -f "$vimrc" ]] || fail 'missing .vimrc'
[[ -f "$settings" ]] || fail 'missing settings.toml'

require_line 'set number'
require_line 'set shiftwidth=4'
require_line 'set softtabstop=4'
require_line 'set expandtab'
require_line 'set autoindent'
require_line 'set smartindent'
require_line 'filetype plugin indent on'
require_line 'syntax enable'

grep -q '^\[vim\]$' "$settings" || fail 'missing [vim] section'
grep -q '^shiftwidth = 4$' "$settings" || fail 'missing shiftwidth setting'
grep -q '^expandtab = true$' "$settings" || fail 'missing expandtab setting'

printf 'checks passed\n'
