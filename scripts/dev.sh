#!/bin/sh
# Embedded in brz. A failed build leaves the previous process running.
set -eu
tool=$1
source=$2
work=$3
[ "$0" = "$work/dev.sh" ] && [ -f "$work/dev.sh" ] || exit 2
pid=
stop_child() {
  if [ -n "$pid" ]; then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; pid=; fi
}
cleanup() { stop_child; rm -rf "$work"; }
trap cleanup EXIT
trap 'exit 0' INT TERM HUP
base=$(dirname "$source")
candidate=$base
while [ "$candidate" != / ] && [ "$candidate" != . ]; do
  if [ -f "$candidate/breeze.toml" ]; then base=$candidate; break; fi
  parent=$(dirname "$candidate")
  [ "$parent" != "$candidate" ] || break
  candidate=$parent
done
while :; do
  find "$base" -type f \( -name '*.brz' -o -name breeze.lock -o -name breeze.toml \) -exec cksum {} + | sort > "$work/files"
  if ! cmp -s "$work/files" "$work/last"; then
    mv "$work/files" "$work/last"
    if "$tool" build "$source" --debug --dev-build -o "$work/next"; then
      stop_child
      suffix=
      if [ -f "$work/next.exe" ]; then suffix=.exe; fi
      mv "$work/next$suffix" "$work/live$suffix"
      "$work/live$suffix" &
      pid=$!
      echo "Breeze reloaded" >&2
    fi
  fi
  sleep 0.25
done
