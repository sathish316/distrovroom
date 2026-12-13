#!/usr/bin/env bash
# Add distrovroom to omnicli as a subcommand, so you run it as `omnicli distrovroom ...`.
# Nothing new goes on your PATH: omnicli keeps it in its own store, and
# `omnicli list`, `omnicli --help` and `omnicli show distrovroom` are where you find it.
#
#   ./install-omnicli-subcommand.sh              build it and add it to omnicli
#   ./install-omnicli-subcommand.sh --uninstall  remove it from omnicli
#   ./install-omnicli-subcommand.sh --dry-run    show what would happen
#
# Inside omnicli_apps (this repo at apps/distrovroom), it builds this checkout with
# the omnicli source next to it. In a clone of its own, it calls the omnicli on
# your PATH, which builds the copy in the omnicli_apps it is set up with.
# For a global install without omnicli, use ./install.sh.
set -euo pipefail

app="distrovroom"
here="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
apps_dir="$(dirname "$here")"
action="install"
extra=()

while [[ $# -gt 0 ]]; do
  case "$1" in
    --uninstall) action="uninstall" ;;
    --dry-run) extra+=(--dry-run) ;;
    -h|--help) sed -n '2,13p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
  shift
done

if [[ -f "$apps_dir/omnicli/src/index.ts" ]]; then
  # Embedded in omnicli_apps: use the omnicli source beside it, which matches
  # this checkout, and point it at this apps folder.
  export OMNICLI_APPS_DIR="$apps_dir"
  if command -v bun >/dev/null 2>&1; then
    run=(bun run "$apps_dir/omnicli/src/index.ts")
  elif command -v omnicli >/dev/null 2>&1; then
    run=(omnicli)
  else
    echo "error: needs bun (to run omnicli from $apps_dir/omnicli) or omnicli on your PATH" >&2
    exit 1
  fi
elif command -v omnicli >/dev/null 2>&1; then
  run=(omnicli)
  echo "note: this clone is not inside omnicli_apps, so omnicli uses its own copy of $app" >&2
else
  echo "error: omnicli was not found." >&2
  echo "  Clone omnicli_apps and run this script from apps/$app there, or install omnicli first:" >&2
  echo "  git clone --recurse-submodules -b develop-duet git@github.com:sathish316/omnicli_apps.git" >&2
  exit 1
fi

"${run[@]}" "$action" "$app" ${extra[@]+"${extra[@]}"}
