#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="${1:-.}"
if [[ ! -d "$PROJECT_DIR" ]]; then
  printf 'Project directory does not exist: %s\n' "$PROJECT_DIR" >&2
  exit 2
fi
PROJECT_DIR="$(cd -- "$PROJECT_DIR" && pwd)"

section() { printf '\n==== %s ====\n' "$1"; }

section 'Host information'
if [[ -r /etc/os-release ]]; then
  # shellcheck disable=SC1091
  . /etc/os-release
  printf 'Operating system: %s\n' "${PRETTY_NAME:-unknown}"
fi
if command -v dpkg >/dev/null 2>&1; then
  printf 'Package architecture: %s\n' "$(dpkg --print-architecture)"
fi
printf 'Project directory: %s\n' "$PROJECT_DIR"

section 'Available build commands'
commands=(java javac keytool aapt aapt2 apksigner zip unzip zipalign d8 r8 gradle adb kotlinc aidl)
for cmd in "${commands[@]}"; do
  if command -v "$cmd" >/dev/null 2>&1; then
    printf 'FOUND    %-12s %s\n' "$cmd" "$(command -v "$cmd")"
  else
    printf 'MISSING  %-12s\n' "$cmd"
  fi
done

section 'Common build and project configuration files'
found=0
while IFS= read -r -d '' file; do
  printf '%s\n' "${file#"$PROJECT_DIR"/}"
  found=1
done < <(find "$PROJECT_DIR" -maxdepth 4 -type f \( \
  -name 'build.sh' -o -name 'compile.sh' -o -name 'make.sh' -o \
  -name 'gradlew' -o -name 'settings.gradle' -o -name 'settings.gradle.kts' -o \
  -name 'build.gradle' -o -name 'build.gradle.kts' -o -name 'gradle-wrapper.properties' -o \
  -name 'gradle.properties' -o -name 'pom.xml' -o -name 'AndroidManifest.xml' \
  \) -print0 | sort -z)
if [[ "$found" -eq 0 ]]; then
  echo 'No common build or configuration files found within four directory levels.'
fi

section 'Android platform JAR files'
mapfile -t platform_jars < <(find "$PROJECT_DIR" -maxdepth 8 -type f -name android.jar -print 2>/dev/null | head -n 30)
if ((${#platform_jars[@]})); then
  printf '%s\n' "${platform_jars[@]}"
else
  echo 'No android.jar found inside the project directory.'
fi

if [[ -n "${ANDROID_HOME:-}" ]]; then
  printf 'ANDROID_HOME: %s\n' "$ANDROID_HOME"
elif [[ -n "${ANDROID_SDK_ROOT:-}" ]]; then
  printf 'ANDROID_SDK_ROOT: %s\n' "$ANDROID_SDK_ROOT"
else
  echo 'ANDROID_HOME / ANDROID_SDK_ROOT: not set'
fi

section 'Build entry-point candidates'
mapfile -t build_entries < <(find "$PROJECT_DIR" -maxdepth 4 -type f \( \
  -name 'build.sh' -o -name 'compile.sh' -o -name 'make.sh' -o -name 'gradlew' \
  \) -print 2>/dev/null | sort | head -n 40)
if ((${#build_entries[@]})); then
  printf '%s\n' "${build_entries[@]}"
else
  echo 'No common shell or Gradle build entry point found.'
fi

cat <<'NOTE'

Diagnostic complete. This script only inventories files and commands; it does not
execute project code, install dependencies, or modify the project. Inspect the
actual build configuration before selecting additional tools or running a build.
NOTE
