#!/usr/bin/env python3
"""Cross-check the JSON and CSV package manifests against bundled .deb metadata."""

from __future__ import annotations

import csv
import json
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
JSON_PATH = ROOT / "package-manifest.json"
CSV_PATH = ROOT / "package-manifest.csv"


def control_value(package_file: Path, field: str) -> str:
    result = subprocess.run(
        ["dpkg-deb", "-f", str(package_file), field],
        check=True,
        text=True,
        capture_output=True,
    )
    return result.stdout.strip()


def fail(message: str) -> None:
    print(f"Manifest validation failed: {message}", file=sys.stderr)
    raise SystemExit(1)


def main() -> int:
    try:
        manifest = json.loads(JSON_PATH.read_text(encoding="utf-8"))
        with CSV_PATH.open(newline="", encoding="utf-8") as stream:
            csv_rows = list(csv.DictReader(stream))
    except (OSError, json.JSONDecodeError, csv.Error) as exc:
        fail(str(exc))

    packages = manifest.get("bundled_packages")
    if not isinstance(packages, list):
        fail("JSON manifest does not contain a bundled_packages array")
    if manifest.get("package_count") != len(packages):
        fail("package_count does not match bundled_packages length")
    if len(csv_rows) != len(packages):
        fail("CSV and JSON manifests have different package counts")

    json_by_file = {item.get("file"): item for item in packages}
    csv_by_file = {item.get("file"): item for item in csv_rows}
    if len(json_by_file) != len(packages) or len(csv_by_file) != len(csv_rows):
        fail("a package file appears more than once in a manifest")
    if set(json_by_file) != set(csv_by_file):
        fail("CSV and JSON manifests list different package files")

    for relative_path, item in json_by_file.items():
        package_file = ROOT / relative_path
        if not package_file.is_file():
            fail(f"package file is missing: {relative_path}")
        row = csv_by_file[relative_path]
        actual = {
            "package": control_value(package_file, "Package"),
            "version": control_value(package_file, "Version"),
            "architecture": control_value(package_file, "Architecture"),
            "depends": control_value(package_file, "Depends"),
            "source_package": control_value(package_file, "Source") or None,
            "maintainer": control_value(package_file, "Maintainer") or None,
            "homepage": control_value(package_file, "Homepage") or None,
        }

        for key, value in actual.items():
            if item.get(key) != value:
                fail(f"{relative_path}: JSON field {key!r} does not match package metadata")

        csv_fields = {
            "package": "package",
            "version": "version",
            "architecture": "architecture",
            "depends": "declared_dependencies",
            "source_package": "source_package",
            "maintainer": "maintainer",
            "homepage": "homepage",
        }
        for json_key, csv_key in csv_fields.items():
            expected = actual[json_key] or ""
            if row.get(csv_key, "") != expected:
                fail(f"{relative_path}: CSV field {csv_key!r} does not match package metadata")

        if row.get("role") != item.get("role"):
            fail(f"{relative_path}: role differs between CSV and JSON manifests")
        if row.get("why_included") != item.get("purpose"):
            fail(f"{relative_path}: purpose differs between CSV and JSON manifests")
        csv_commands = [value for value in row.get("commands_provided", "").split(";") if value]
        if csv_commands != item.get("commands"):
            fail(f"{relative_path}: command list differs between CSV and JSON manifests")

    print(f"Manifest cross-check passed: {len(packages)} JSON/CSV records match the bundled Debian metadata.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
