#!/usr/bin/env bash
# Build distro-vroom and install it globally, as a command on your PATH.
#
#   ./install.sh               build and install ~/.local/bin/distro-vroom
#   ./install.sh --uninstall   remove it
#   BIN_DIR=DIR ./install.sh   install into DIR instead
#
# To run it as `omnicli distrovroom` instead, use ./install-omnicli-subcommand.sh.
set -euo pipefail

BIN_DIR="${BIN_DIR:-$HOME/.local/bin}"
target="$BIN_DIR/distro-vroom"
cd "$(dirname "$0")"

case "${1:-}" in
  --uninstall)
    rm -f "$target"
    echo "Removed $target"
    exit 0 ;;
  -h|--help) sed -n '2,8p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
  "") ;;
  *) echo "unknown option: $1" >&2; exit 2 ;;
esac

./build.sh
# mkdir + install -m, not install -D, which macOS's install does not have.
mkdir -p "$BIN_DIR"
install -m 755 ./distro-vroom "$target"
echo "Installed to $target"
case ":${PATH}:" in
  *":${BIN_DIR}:"*) ;;
  *) echo "Note: $BIN_DIR is not on your PATH" ;;
esac
