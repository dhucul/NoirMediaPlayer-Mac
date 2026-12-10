#!/bin/bash
# Fetch into the destination filesystem and publish only after verification.
fetch_verified() (
  set -euo pipefail
  local url="$1" destination="$2" hash="$3" temporary
  valid() { printf '%s  %s\n' "$hash" "$1" | shasum -a 256 -c - >/dev/null 2>&1; }
  if [[ -f "$destination" ]] && valid "$destination"; then return; fi
  temporary="$(mktemp "${destination}.XXXXXXXX")"
  trap 'rm -f "$temporary"' EXIT
  curl --fail --location --proto '=https' --tlsv1.2 --output "$temporary" "$url"
  valid "$temporary" || { echo "Checksum mismatch for $url" >&2; return 1; }
  mv -f "$temporary" "$destination"
)
