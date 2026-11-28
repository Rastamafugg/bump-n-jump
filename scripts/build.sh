#!/usr/bin/env bash
set -euo pipefail
ROOT=$(cd -- "$(dirname -- "$0")/.." && pwd)
cd "$ROOT"

usage() {
  echo "usage: bash scripts/build.sh {check-env|extract|coco-screens|audio-tester|audio-tester-run|game|game-run|build}" >&2
}

fail() {
  echo "ERROR: $*" >&2
  exit 1
}

tool_path() {
  command -v "$1" || return 1
}

version_line() {
  local tool="$1"
  shift
  local path
  path=$(tool_path "$tool") || fail "required command not found: $tool"
  printf '%s: %s (%s)\n' "$tool" "$path" "$("$@" 2>&1 | head -n 1)"
}

check_env() {
  local missing=0
  for tool in python3 lwasm xroar mame; do
    if ! command -v "$tool" >/dev/null 2>&1; then
      echo "MISSING: $tool" >&2
      missing=1
    fi
  done
  if (( missing )); then
    exit 1
  fi

  version_line python3 python3 --version
  python3 -c 'import PIL; print("Pillow:", PIL.__version__)' || fail "Pillow is unavailable to python3"
  version_line lwasm lwasm --version
  version_line xroar xroar --version
  version_line mame mame -version

  local rom="$HOME/mame/roms/bnj.zip"
  [[ -f "$rom" ]] || fail "MAME ROM archive not found: $rom"
  printf 'MAME ROM archive: %s\n' "$rom"
  mame -verifyroms bnj || fail "mame -verifyroms bnj failed"
  echo "Environment check passed."
}

case "${1:-check-env}" in
  check-env)
    check_env
    ;;
  extract)
    echo "Phase not implemented: arcade asset and audio extraction (extract)." >&2
    usage
    exit 1
    ;;
  coco-screens)
    echo "Phase not implemented: CoCo 3 screen adaptation (coco-screens)." >&2
    usage
    exit 1
    ;;
  audio-tester|audio-tester-run)
    echo "Phase not implemented: GMC audio tester build and run (${1})." >&2
    usage
    exit 1
    ;;
  game|game-run)
    echo "Phase not implemented: game engine build and run (${1})." >&2
    usage
    exit 1
    ;;
  build)
    echo "Phase not implemented: project build pipeline (build)." >&2
    usage
    exit 1
    ;;
  *)
    echo "Unknown build action: ${1}" >&2
    usage
    exit 2
    ;;
esac