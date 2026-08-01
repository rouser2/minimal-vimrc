#!/usr/bin/env bash
set -euo pipefail

script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
source_file="$script_dir/.vimrc"
target=${VIMRC_TARGET:-"$HOME/.vimrc"}
backup_dir=${VIMRC_BACKUP_DIR:-"$HOME/.vim-backups"}
dry_run=0
no_backup=0

usage() {
  cat <<'USAGE'
Usage: install.sh [options]

Options:
  --target PATH       install destination
  --backup-dir DIR    backup directory
  --no-backup         skip backup when replacing a file
  --dry-run           print actions without writing
  --help              show this help
USAGE
}

while (($#)); do
  case "$1" in
    --target)
      if [[ $# -lt 2 ]]; then
        printf 'missing value for --target\n' >&2
        exit 1
      fi
      target=$2
      shift 2
      ;;
    --backup-dir)
      if [[ $# -lt 2 ]]; then
        printf 'missing value for --backup-dir\n' >&2
        exit 1
      fi
      backup_dir=$2
      shift 2
      ;;
    --no-backup)
      no_backup=1
      shift
      ;;
    --dry-run)
      dry_run=1
      shift
      ;;
    --help)
      usage
      exit 0
      ;;
    *)
      printf 'unknown option: %s\n' "$1" >&2
      usage >&2
      exit 1
      ;;
  esac
done

if [[ ! -f "$source_file" ]]; then
  printf 'missing source: %s\n' "$source_file" >&2
  exit 1
fi

if [[ -d "$target" ]]; then
  printf 'target is a directory: %s\n' "$target" >&2
  exit 2
fi

if [[ -e "$target" ]] && cmp -s "$source_file" "$target"; then
  printf 'already up to date: %s\n' "$target"
  exit 0
fi

target_dir=$(dirname -- "$target")

if [[ "$dry_run" -eq 1 ]]; then
  printf 'would install %s from %s\n' "$target" "$source_file"
  if [[ ! -d "$target_dir" ]]; then
    printf 'would create parent directory %s\n' "$target_dir"
  fi
  if [[ -e "$target" && "$no_backup" -eq 0 ]]; then
    printf 'would back up %s under %s\n' "$target" "$backup_dir"
  fi
  exit 0
fi

if [[ -e "$target" && "$no_backup" -eq 0 ]]; then
  mkdir -p "$backup_dir"
  timestamp=$(date +%Y%m%d%H%M%S)
  backup_file="$backup_dir/.vimrc.$timestamp.$$"
  cp -p "$target" "$backup_file"
  printf 'backed up %s to %s\n' "$target" "$backup_file"
fi

mkdir -p "$target_dir"
cp "$source_file" "$target"
printf 'installed %s from %s\n' "$target" "$source_file"
