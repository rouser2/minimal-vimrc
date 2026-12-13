#!/usr/bin/env bash
set -euo pipefail

repo_root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
vimrc="$repo_root/.vimrc"
settings="$repo_root/settings.toml"
installer="$repo_root/install.sh"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

require_line() {
  grep -qxF "$1" "$vimrc" || fail "missing vimrc line: $1"
}

[[ -f "$vimrc" ]] || fail 'missing .vimrc'
[[ -f "$settings" ]] || fail 'missing settings.toml'
[[ -x "$installer" ]] || fail 'install.sh is not executable'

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

"$installer" --help >/dev/null || fail 'install --help failed'

tmp_dir=$(mktemp -d)
trap 'rm -rf "$tmp_dir"' EXIT

VIMRC_TARGET="$tmp_dir/.vimrc" VIMRC_BACKUP_DIR="$tmp_dir/backups" "$installer" --dry-run >/dev/null
[[ ! -e "$tmp_dir/.vimrc" ]] || fail 'dry run wrote target'
[[ ! -e "$tmp_dir/backups" ]] || fail 'dry run created backup directory'

VIMRC_TARGET="$tmp_dir/.vimrc" VIMRC_BACKUP_DIR="$tmp_dir/backups" "$installer" >/dev/null
cmp -s "$vimrc" "$tmp_dir/.vimrc" || fail 'installed vimrc mismatch'

printf '\n" local change\n' >> "$tmp_dir/.vimrc"
VIMRC_TARGET="$tmp_dir/.vimrc" VIMRC_BACKUP_DIR="$tmp_dir/backups" "$installer" >/dev/null
[[ -d "$tmp_dir/backups" ]] || fail 'backup directory missing'
cmp -s "$vimrc" "$tmp_dir/.vimrc" || fail 'second install mismatch'

printf 'checks passed\n'
