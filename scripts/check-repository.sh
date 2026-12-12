#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
CORE_DIR="$ROOT_DIR/packages/core"
MANIFEST="$ROOT_DIR/package-manifest.csv"

for cmd in dpkg-deb sha256sum awk find; do
  command -v "$cmd" >/dev/null 2>&1 || {
    printf 'Missing validation command: %s\n' "$cmd" >&2
    exit 2
  }
done

[[ -f "$MANIFEST" ]] || { echo 'Missing package-manifest.csv.' >&2; exit 1; }
[[ -f "$ROOT_DIR/package-manifest.json" ]] || { echo 'Missing package-manifest.json.' >&2; exit 1; }
[[ -f "$ROOT_DIR/SHA256SUMS" ]] || { echo 'Missing SHA256SUMS.' >&2; exit 1; }
[[ -d "$CORE_DIR" ]] || { echo 'Missing packages/core directory.' >&2; exit 1; }

shopt -s nullglob
DEBS=("$CORE_DIR"/*.deb)
EXPECTED_COUNT=12
if [[ ${#DEBS[@]} -ne $EXPECTED_COUNT ]]; then
  printf 'Expected %s Debian packages; found %s.\n' "$EXPECTED_COUNT" "${#DEBS[@]}" >&2
  exit 1
fi

(
  cd "$ROOT_DIR"
  sha256sum --check --strict SHA256SUMS
)

rows=0
TMP_AUDIT="$(mktemp -d)"
trap 'rm -rf "$TMP_AUDIT"' EXIT

# The manifest columns used here are the first four fields. The remaining
# columns may contain commas inside the dependency field and are not split.
while IFS=, read -r rel_file expected_pkg expected_version expected_arch _remaining; do
  [[ "$rel_file" == 'file' ]] && continue
  [[ -n "$rel_file" ]] || continue
  rows=$((rows + 1))

  deb="$ROOT_DIR/$rel_file"
  [[ -f "$deb" ]] || { printf 'Manifest package file is missing: %s\n' "$rel_file" >&2; exit 1; }

  actual_pkg="$(dpkg-deb -f "$deb" Package)"
  actual_version="$(dpkg-deb -f "$deb" Version)"
  actual_arch="$(dpkg-deb -f "$deb" Architecture)"

  [[ "$actual_pkg" == "$expected_pkg" ]] || {
    printf 'Package-name mismatch for %s: found %s; expected %s.\n' "$rel_file" "$actual_pkg" "$expected_pkg" >&2
    exit 1
  }
  [[ "$actual_version" == "$expected_version" ]] || {
    printf 'Version mismatch for %s: found %s; expected %s.\n' "$rel_file" "$actual_version" "$expected_version" >&2
    exit 1
  }
  [[ "$actual_arch" == "$expected_arch" ]] || {
    printf 'Architecture mismatch for %s: found %s; expected %s.\n' "$rel_file" "$actual_arch" "$expected_arch" >&2
    exit 1
  }

  control_dir="$TMP_AUDIT/$actual_pkg"
  mkdir -p "$control_dir"
  dpkg-deb --control "$deb" "$control_dir"
  for maint_script in preinst postinst prerm postrm; do
    if [[ -f "$control_dir/$maint_script" ]]; then
      printf 'Package %s contains maintainer script %s; review it before installation.\n' "$actual_pkg" "$maint_script" >&2
      exit 1
    fi
  done
done < "$MANIFEST"

if [[ "$rows" -ne $EXPECTED_COUNT ]]; then
  printf 'Expected %s manifest entries; found %s.\n' "$EXPECTED_COUNT" "$rows" >&2
  exit 1
fi

manifest_files="$(awk -F, 'NR > 1 && NF >= 4 { print $1 }' "$MANIFEST" | sort)"
disk_files="$(find "$CORE_DIR" -maxdepth 1 -type f -name '*.deb' -printf 'packages/core/%f\n' | sort)"
if [[ "$manifest_files" != "$disk_files" ]]; then
  echo 'The package directory and package manifest do not describe the same file set.' >&2
  diff -u <(printf '%s\n' "$manifest_files") <(printf '%s\n' "$disk_files") || true
  exit 1
fi

if command -v python3 >/dev/null 2>&1; then
  python3 "$ROOT_DIR/scripts/check-manifests.py"
else
  echo 'Python 3 is not installed; CSV/JSON cross-validation was skipped.' >&2
fi

printf 'Repository validation passed: %s packages, SHA-256 checksums, package identities, versions, architectures, and maintainer-script checks.\n' "$EXPECTED_COUNT"
echo 'Note: repository-local checksums do not authenticate the original package publisher.'
