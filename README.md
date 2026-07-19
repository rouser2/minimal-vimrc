# minimal-vimrc

Minimal Vim configuration with line numbers, four-space indentation, and a small installer.

## Quick start

git clone https://github.com/rouser2/minimal-vimrc.git
cd minimal-vimrc
./install.sh --dry-run
./install.sh

The installer copies `.vimrc` to `~/.vimrc`. Existing files are backed up first.

## Options

| Flag | Default | Purpose |
| --- | --- | --- |
| `--target PATH` | `$VIMRC_TARGET` or `~/.vimrc` | Install destination. |
| `--backup-dir DIR` | `$VIMRC_BACKUP_DIR` or `~/.vim-backups` | Backup directory. |
| `--no-backup` | off | Skip backup when replacing a file. |
| `--dry-run` | off | Print actions without writing. |
| `--help` | off | Show usage and exit. |

Environment variables:

| Variable | Default | Purpose |
| --- | --- | --- |
| `VIMRC_TARGET` | `~/.vimrc` | Default install path. |
| `VIMRC_BACKUP_DIR` | `~/.vim-backups` | Default backup path. |

Exit codes:

| Code | Meaning |
| --- | --- |
| `0` | Success or already up to date. |
| `1` | Usage error or missing source file. |
| `2` | Copy, backup, or target error. |

## Example

$ ./install.sh --target /tmp/vimrc-test --dry-run
would install /tmp/vimrc-test from /path/to/.vimrc
would create parent directory /tmp
$ ./install.sh --target /tmp/vimrc-test
installed /tmp/vimrc-test from /path/to/.vimrc

## Configuration

The checked-in `settings.toml` mirrors the main defaults: line numbers on,
relative numbers off, four-space indentation, and filetype-aware indenting.
The actual editor settings live in `.vimrc`.

## Tests

./tests/check.sh
