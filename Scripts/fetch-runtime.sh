#!/bin/bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
CACHE="$ROOT/build/runtime"
mkdir -p "$CACHE"
IMAGE="$CACHE/vlc-3.0.23-arm64.dmg"
source "$ROOT/Scripts/fetch-verified.sh"
fetch_verified https://download.videolan.org/pub/videolan/vlc/3.0.23/macosx/vlc-3.0.23-arm64.dmg "$IMAGE" fc6fac08d87f538517d44aca0c5e7a244b67c8c4cb589bf478363a7315fd5e0d
MOUNT="$CACHE/mount"
mkdir -p "$MOUNT"
hdiutil attach -readonly -nobrowse -mountpoint "$MOUNT" "$IMAGE"
trap 'hdiutil detach "$MOUNT" >/dev/null' EXIT
NOIR_VLC_APP="$MOUNT/VLC.app" bash "$ROOT/Scripts/build.sh"
