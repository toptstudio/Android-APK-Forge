#!/usr/bin/env bash
set -uo pipefail

required=(java javac keytool zip unzip aapt aapt2 apksigner)
project_tools=(zipalign d8 r8 adb gradle kotlinc aidl)
missing=0

printf '%s\n' 'Required baseline commands'
for tool in "${required[@]}"; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf 'FOUND    %-12s %s\n' "$tool" "$(command -v "$tool")"
  else
    printf 'MISSING  %-12s\n' "$tool"
    missing=1
  fi
done

printf '\n%s\n' 'Common project-specific commands (not bundled; install only when required)'
for tool in "${project_tools[@]}"; do
  if command -v "$tool" >/dev/null 2>&1; then
    printf 'FOUND    %-12s %s\n' "$tool" "$(command -v "$tool")"
  else
    printf 'NOT FOUND %-12s\n' "$tool"
  fi
done

if command -v java >/dev/null 2>&1; then
  printf '\nJava runtime: '
  java -version 2>&1 | head -n 1 || true
fi
if command -v javac >/dev/null 2>&1; then
  printf 'Java compiler: '
  javac -version 2>&1 | head -n 1 || true
fi

if [[ "$missing" -ne 0 ]]; then
  echo 'Baseline verification failed: one or more required commands are missing.' >&2
  exit 1
fi

echo
echo 'Baseline command verification passed. Project-specific requirements must be assessed separately.'
