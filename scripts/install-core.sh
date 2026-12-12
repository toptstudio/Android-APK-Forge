#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
YES=0

usage() {
  cat <<'USAGE'
Usage: scripts/install-core.sh [--yes] [--help]

Installs the 12 bundled Debian packages and requests default-jdk, zip, and unzip
from the host's configured APT repositories. Supports Debian 13 Trixie amd64 only.

Options:
  --yes    Skip the interactive confirmation. Use only after explicit authorization.
  --help   Display this help message.
USAGE
}

while (($#)); do
  case "$1" in
    --yes) YES=1 ;;
    --help|-h) usage; exit 0 ;;
    *) printf 'Unknown option: %s\n' "$1" >&2; usage >&2; exit 2 ;;
  esac
  shift
done

bash "$ROOT_DIR/scripts/preflight.sh"

cat <<'PLAN'
Installation plan
-----------------
- Install the 12 Debian packages in packages/core/.
- Request default-jdk, zip, and unzip from configured APT repositories.
- Run apt-get update and allow APT to resolve declared dependencies.
- Verify the baseline build commands after installation.

This operation changes the host system, requires administrator privileges,
and depends on accessible, trusted APT repositories.
PLAN

if [[ "$YES" -ne 1 ]]; then
  if [[ ! -t 0 ]]; then
    echo 'Non-interactive installation requires --yes after explicit authorization.' >&2
    exit 2
  fi
  read -r -p 'Proceed with installation? [y/N] ' answer
  case "$answer" in
    y|Y|yes|YES) ;;
    *) echo 'Installation cancelled. No packages were installed.'; exit 0 ;;
  esac
fi

if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
  if ! command -v sudo >/dev/null 2>&1; then
    echo 'Administrator privileges are required, but sudo is not available.' >&2
    exit 1
  fi
  if [[ "$YES" -eq 1 ]]; then
    exec sudo bash "$ROOT_DIR/scripts/install-core.sh" --yes
  else
    exec sudo bash "$ROOT_DIR/scripts/install-core.sh" --yes
  fi
fi

apt-get update

shopt -s nullglob
DEB_FILES=("$ROOT_DIR"/packages/core/*.deb)
if [[ ${#DEB_FILES[@]} -ne 12 ]]; then
  printf 'Expected 12 local Debian packages; found %s.\n' "${#DEB_FILES[@]}" >&2
  exit 1
fi

apt-get install -y --no-install-recommends \
  "${DEB_FILES[@]}" \
  default-jdk zip unzip

bash "$ROOT_DIR/scripts/verify-tools.sh"
echo
echo 'Installation and baseline command verification completed successfully.'
