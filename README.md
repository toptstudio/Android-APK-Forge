# Android APK Forge

A focused Debian 13 toolkit for Android resource compilation and APK signing.

Android APK Forge packages a defined set of Debian build tools and supporting runtime libraries for two build stages:

- **Android resource compilation:** `aapt` and `aapt2` from the bundled Debian `aapt` package.
- **APK signing and verification:** `apksigner` and its Java library dependency.

The installer also requests a JDK, `zip`, and `unzip` from the host's configured Debian APT repositories. Package identities, versions, architectures, declared dependencies, copyright notices, checksums, installation steps, and limitations are documented in this repository.

This is an independently maintained third-party package bundle. It is not a complete Android SDK and does not guarantee that an arbitrary Android application can be built without additional project-specific components.

## Supported environment

| Item | Supported configuration |
|---|---|
| Operating system | Debian GNU/Linux 13 (Trixie) |
| Architecture | `amd64` (x86-64) |
| Package manager | APT / `dpkg` |
| Installation privileges | Administrator access |
| Network | Access to the trusted Debian APT repositories already configured on the host |

The bundled binary packages are not intended for Android/Termux, Ubuntu, Debian 12, Alpine Linux, ARM64, Windows, or macOS. Do not force-install them on an unsupported system.

## Included components

| Component | Purpose | Source |
|---|---|---|
| `aapt`, `aapt2` | Android resource compilation and packaging | Bundled `aapt` Debian package |
| `apksigner` | APK signing and signature verification | Bundled `apksigner` Debian package |
| Android shared libraries | Runtime dependencies for the bundled resource tools | Bundled `android-lib*` packages |
| Java Development Kit | Java runtime, compiler, and key-management commands | Installed from configured APT repositories |
| `zip`, `unzip` | Archive operations commonly used by build scripts | Installed from configured APT repositories |

The repository contains 12 Debian packages. See [`package-manifest.csv`](package-manifest.csv), [`package-manifest.json`](package-manifest.json), and [`docs/PACKAGE_DEPENDENCIES.md`](docs/PACKAGE_DEPENDENCIES.md) for the package inventory and dependency details.

## Installation

Run these commands from the repository root.

### 1. Validate the repository contents

```bash
bash scripts/check-repository.sh
```

This checks the expected package set, local SHA-256 checksums, package metadata, manifest consistency, and the presence of standard Debian maintainer scripts.

### 2. Check host compatibility

```bash
bash scripts/preflight.sh
```

The preflight check is read-only. It verifies Debian 13 and `amd64` compatibility and does not install packages or change system configuration.

### 3. Review and install

Read [`SECURITY.md`](SECURITY.md) and inspect [`scripts/install-core.sh`](scripts/install-core.sh) before approving system changes. Then run:

```bash
bash scripts/install-core.sh
```

The installer asks for confirmation unless `--yes` is provided. It requires administrator privileges, runs `apt-get update`, installs the 12 bundled packages, and requests the following packages from the configured APT repositories:

- `default-jdk`
- `zip`
- `unzip`

APT may install additional dependencies required by the bundled packages. The installer does not add APT repositories or signing keys.

For an unattended environment, `--yes` skips the installer's confirmation prompt. Use it only after reviewing the plan and explicitly authorizing the system changes:

```bash
bash scripts/install-core.sh --yes
```

### 4. Verify the installed commands

```bash
bash scripts/verify-tools.sh
```

The baseline check expects `java`, `javac`, `keytool`, `zip`, `unzip`, `aapt`, `aapt2`, and `apksigner`. It also reports common project-specific tools when present.

## Inspect an Android project

The project diagnostic script performs a read-only inventory of common Android build files, platform JARs, and available build commands:

```bash
bash scripts/diagnose-project.sh /path/to/android-project
```

Review the project's own source files, build script, and documentation before executing any project command. Depending on the project, additional components may be required, including:

- Android platform `android.jar`
- D8 or R8
- `zipalign`
- Gradle and Android Gradle Plugin
- Kotlin compiler
- AIDL
- Android NDK or another native toolchain
- Project-specific libraries, resources, or SDK components

These components are not bundled here. Install only the requirements identified by the actual project configuration. This toolkit alone is not sufficient to compile every Android project.

The bundled AAPT package version is `1:14~beta1-3`. Projects with strict resource-tool version requirements should confirm compatibility with this revision before using it for a release build.

## Repository layout

```text
Android-APK-Forge/
├── .github/                  # CI workflow and contribution templates
├── docs/                     # Build scope and package dependency reference
├── licenses/                 # Package-specific upstream copyright notices
├── packages/core/             # 12 Debian packages
├── scripts/                   # Validation, installation, and diagnostic tools
├── AGENTS.md                  # Instructions for automated development tools
├── BUILD_GUIDE.md             # Detailed installation and build workflow
├── CHANGELOG.md               # Repository change history
├── CONTRIBUTING.md            # Contribution requirements
├── GITHUB_ABOUT.md            # Suggested GitHub description and topics
├── LICENSE                    # License for original project materials only
├── MAINTAINER_CHECKLIST.md    # Package maintenance checklist
├── PROVENANCE.md              # Package source and authenticity records
├── README.md                  # Project overview and quick start
├── SECURITY.md                # Security and installation considerations
├── SHA256SUMS                 # Package file integrity checksums
├── THIRD_PARTY_NOTICES.md    # Third-party acknowledgements
├── package-manifest.csv      # Tabular package inventory
└── package-manifest.json     # Machine-readable package inventory
```

## Validation and integrity

Run the full repository check at any time:

```bash
bash scripts/check-repository.sh
```

The validation script checks that the expected 12 `.deb` files exist, verifies the recorded SHA-256 values, compares package names/versions/architectures with the CSV manifest, checks the package directory against the manifest, and checks for standard executable Debian maintainer scripts. When Python 3 is available, it also cross-validates the CSV and JSON manifests against the actual package control metadata.

**A checksum is an integrity check, not proof of publisher authenticity.** A checksum file stored beside the packages cannot independently prove that the packages came from Debian. For stronger provenance assurance, compare package hashes with Debian's signed repository metadata or obtain the same versions directly through trusted Debian APT. See [`PROVENANCE.md`](PROVENANCE.md) and [`SECURITY.md`](SECURITY.md).

## Automation and development tools

[`AGENTS.md`](AGENTS.md) defines the inspection, compatibility, authorization, and reporting process for compatible coding agents. [`BUILD_GUIDE.md`](BUILD_GUIDE.md) provides the corresponding workflow for maintainers and developers.

These documents provide instructions only. They do not grant any tool, service, or user access to a repository, shell, network connection, or administrator privileges.

## Package updates and contributions

Before adding or replacing a package, verify its origin using authenticated repository metadata, inspect its Debian control metadata and contents, review any maintainer scripts, and include the applicable copyright notice. Update both manifests, the dependency reference, and `SHA256SUMS`, then run the repository checks. See [`CONTRIBUTING.md`](CONTRIBUTING.md), [`MAINTAINER_CHECKLIST.md`](MAINTAINER_CHECKLIST.md), and [`PROVENANCE.md`](PROVENANCE.md).

## Licensing and third-party software

The root [`LICENSE`](LICENSE) applies only to original project-authored scripts and documentation. It does not apply to the bundled Debian packages or their extracted copyright notices. Each bundled package retains its own upstream licensing terms; consult the corresponding file under [`licenses/`](licenses/) and [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md) before redistribution or modification.

Android is a trademark of its respective owner. This repository is an independent third-party project and is not an official Android SDK distribution.
