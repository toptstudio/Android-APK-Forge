#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"

bash "$ROOT_DIR/scripts/check-repository.sh"

if [[ ! -r /etc/os-release ]]; then
  echo 'Cannot identify the host: /etc/os-release is unavailable.' >&2
  exit 2
fi
# shellcheck disable=SC1091
. /etc/os-release

if [[ "${ID:-}" != 'debian' || "${VERSION_ID:-}" != 13* ]]; then
  printf 'Unsupported operating system. Required: Debian 13 (Trixie); detected: %s. No installation was performed.\n' "${PRETTY_NAME:-unknown}" >&2
  exit 3
fi

if ! command -v dpkg >/dev/null 2>&1; then
  echo 'The dpkg command is required but was not found.' >&2
  exit 2
fi

architecture="$(dpkg --print-architecture)"
if [[ "$architecture" != 'amd64' ]]; then
  printf 'Unsupported architecture. Required: amd64; detected: %s. No installation was performed.\n' "$architecture" >&2
  exit 3
fi

if ! command -v apt-get >/dev/null 2>&1; then
  echo 'The apt-get command is required but was not found.' >&2
  exit 2
fi

printf 'Host compatibility check passed: %s (%s).\n' "${PRETTY_NAME:-Debian GNU/Linux 13}" "$architecture"
if [[ "${EUID:-$(id -u)}" -eq 0 ]]; then
  echo 'Administrator privileges: available.'
elif command -v sudo >/dev/null 2>&1; then
  echo 'Administrator privileges: sudo is available when authorized.'
else
  echo 'Administrator privileges: unavailable; installation will require a privileged account.'
fi

echo 'No packages were installed and no system configuration was changed.'
