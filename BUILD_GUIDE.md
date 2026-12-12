# Build Environment Guide

This guide describes the supported installation and project-inspection workflow for Android APK Forge.

## 1. Validate repository contents

From the repository root, run:

```bash
bash scripts/check-repository.sh
```

The check validates the bundled `.deb` files against `SHA256SUMS` and the package manifest. It also checks package control metadata and checks for executable `preinst`, `postinst`, `prerm`, or `postrm` maintainer scripts.

Do not continue if validation fails. Record the complete error and investigate the changed or missing file.

## 2. Check host compatibility

```bash
bash scripts/preflight.sh
```

The supported target is Debian GNU/Linux 13 (Trixie), `amd64`. The preflight is read-only. It does not install packages or change system configuration.

Do not bypass the operating-system or architecture checks. Use a compatible host or select a package set intended for the actual system.

## 3. Review and install

Review `scripts/install-core.sh` and `SECURITY.md` before installation. The installer:

1. Re-runs repository and host checks.
2. Displays the installation plan.
3. Requests confirmation unless `--yes` was supplied.
4. Runs `apt-get update` against the host's configured APT sources.
5. Installs the 12 local packages and requests `default-jdk`, `zip`, and `unzip` from those sources.
6. Runs the tool verification script.

Installation changes the host and requires administrator privileges. APT may install additional dependencies from configured repositories. The installer does not add repository entries or signing keys.

## 4. Verify the toolchain

```bash
bash scripts/verify-tools.sh
```

The baseline commands are `java`, `javac`, `keytool`, `zip`, `unzip`, `aapt`, `aapt2`, and `apksigner`. The script also reports common project-specific tools when present.

## 5. Inspect an application project

```bash
bash scripts/diagnose-project.sh /path/to/project
```

This is a read-only inventory. It reports host details, available commands, common build files, and Android platform JARs found within the project directory.

After the inventory, inspect the project's actual build files and source. Determine the required SDK platform, build-tools revision, compiler, libraries, and build command. Do not assume this repository provides every dependency.

## 6. Build and verify the application

Run only the build command documented by the project or confirmed by inspecting its build script. Before executing project scripts, review their contents and identify material side effects.

After a build:

- Confirm that the expected APK exists and is non-empty.
- Inspect its package name, version, and SDK metadata where possible.
- Run `apksigner verify --verbose --print-certs <apk>` when the APK is signed.
- Report the exact output path and any tests that were or were not performed.

A successful build does not establish that an app works correctly on a physical device. Runtime testing is a separate step.
