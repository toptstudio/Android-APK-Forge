# Security Policy and Installation Considerations

## Supported platform

The bundled binary packages target Debian GNU/Linux 13 (Trixie), `amd64`. They are not intended for Android/Termux, Ubuntu, Debian 12, Alpine, ARM64, Windows, or macOS. The preflight script rejects unsupported operating systems and architectures.

## Installation impact

`scripts/install-core.sh` requires administrator privileges. It runs `apt-get update`, installs the 12 local `.deb` files through APT, and requests `default-jdk`, `zip`, and `unzip` from the configured package repositories. APT may install additional dependencies.

Review the installer and its package plan before approval. Use only APT sources that are already trusted and configured for the host. This repository does not add repositories or keys.

## Package integrity and provenance

`SHA256SUMS` allows the package files to be checked against the checksum list committed in the same repository revision. It detects accidental corruption and changes relative to that list.

A checksum list stored alongside the packages is not a digital signature and does not independently authenticate the package publisher. An attacker able to replace both a package and the checksum list can make the local check pass. For stronger assurance, compare hashes with Debian's signed repository metadata or download the same package versions through trusted Debian APT.

Package control metadata, including the package name, version, architecture, dependency declarations, source package field, maintainer, and homepage where supplied, is recorded in the manifests. This metadata is not proof of the download channel or chain of custody.

## Maintainer scripts and package contents

The current package set was inspected for the standard executable maintainer scripts `preinst`, `postinst`, `prerm`, and `postrm`. The repository validation script repeats this check. The absence of these scripts does not prove that a binary package is risk-free: the installed executables and shared libraries remain third-party code and should be sourced and reviewed appropriately.

Re-run the repository checks and review package contents, control metadata, maintainer scripts, and copyright notices whenever a `.deb` file is added or replaced.

## Application projects and signing credentials

Application source trees and build scripts may contain arbitrary commands. Inspect them before execution and authorize system changes separately from ordinary read-only inspection.

Never commit production APK signing keystores, passwords, access tokens, CI secrets, or credentials. Keep release signing material outside the repository and use a dedicated test key for development builds. The `.gitignore` file excludes common signing-key and environment-secret file patterns, but it is not a substitute for reviewing staged changes.

## Vulnerability reports

Do not publish unpatched vulnerability details or credentials in public issue reports. Provide the affected package name and version, host architecture, relevant command output, and a minimal reproduction without including secrets. Coordinate sensitive reports privately with the repository maintainer.

## Third-party licensing

The bundled packages retain their upstream copyright and licensing terms. See `THIRD_PARTY_NOTICES.md` and the package-specific notices under `licenses/` before redistributing the binaries.
