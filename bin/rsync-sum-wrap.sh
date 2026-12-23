#!/usr/bin/env sh
set -eu
trap 'exit 0' PIPE
sock="${1:-/tmp/snap.sock}"
nc -U "$sock" | while IFS= read -r target; do
  [ -f "$target" ] || continue
  sum="$(sha256sum "$target" | awk '{print $1}')"
  printf 'path=%s sha256=%s\n' "$target" "$sum"
done