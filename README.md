# ChatGPT APK Forge

**A Debian 13 toolkit for Android resource compilation and APK signing.**

ChatGPT APK Forge packages a focused set of Debian build tools and helper scripts for source-based Android application builds. It provides Android Asset Packaging Tool (AAPT/AAPT2) and APK signing and verification (`apksigner`), together with the Debian runtime libraries required by those tools.

The repository is designed to be straightforward to inspect and operate manually or through a compatible development agent. Package metadata, dependencies, checksums, installation steps, and operating limits are documented in the repository. This is an independent project and is not affiliated with or endorsed by OpenAI, Google, or the Debian project.

> **Scope:** This is a focused build-tools bundle, not a complete Android SDK. It does not guarantee that an arbitrary Android project can be built without additional tools or project dependencies.

## Supported environment

| Item | Supported configuration |
|---|---|
| Operating system | Debian GNU/Linux 13 (Trixie) |
| Architecture | `amd64` (x86-64) |
| Package manager | APT / `dpkg` |
| Privileges | Administrator access for installation |
| Network | Access to the configured, trusted Debian APT repositories |

The bundled `.deb` files are not intended for Android/Termux, Ubuntu, Debian 12, Alpine, ARM64, Windows, or macOS. Do not force-install them on an unsupported system.

## Included components

| Component | Purpose | Source in this repository |
|---|---|---|
| `aapt`, `aapt2` | Android resource compilation and packaging | `aapt` Debian package |
| `apksigner` | APK signing and signature verification | `apksigner` Debian package |
| Android shared libraries | Runtime dependencies for AAPT and related tools | `android-lib*` Debian packages |
| Java Development Kit | Java runtime, compiler, and key tools | Requested from configured APT repositories |
| `zip`, `unzip` | ZIP archive operations used by build scripts | Requested from configured APT repositories |

The repository contains 12 Debian packages. The package inventory records the package name, version, architecture, role, declared dependencies, and available command names. See [`package-manifest.csv`](package-manifest.csv), [`package-manifest.json`](package-manifest.json), and [`docs/PACKAGE_DEPENDENCIES.md`](docs/PACKAGE_DEPENDENCIES.md).

The exact capabilities and exclusions are summarized in [`docs/BUILD_SCOPE.md`](docs/BUILD_SCOPE.md).

## Installation

Clone or download the repository, then run the checks from its root directory.

```bash
# Validate package files, checksums, and package metadata.
bash scripts/check-repository.sh

# Confirm that the host is Debian 13 amd64.
# This command does not install or modify packages.
bash scripts/preflight.sh

# Review the installation plan, then confirm when prompted.
bash scripts/install-core.sh

# Verify the baseline tools after installation.
bash scripts/verify-tools.sh
```

The installer requests the 12 bundled `.deb` files and the following packages from the host's configured APT repositories:

- `default-jdk`
- `zip`
- `unzip`

APT resolves the packages' declared dependencies. The installer runs `apt-get update` and requires administrator privileges. Review [`SECURITY.md`](SECURITY.md) before approving system changes.

For an automated environment, `--yes` skips the installer's confirmation prompt. Use it only after the installation has been reviewed and explicitly authorized:

```bash
bash scripts/install-core.sh --yes
```

## Utility scripts

| Script | Function |
|---|---|
| `scripts/check-repository.sh` | Validates the bundled package set, checksums, package metadata, and maintainer-script presence. |
| `scripts/check-manifests.py` | Cross-checks the CSV and JSON inventories against the actual Debian package metadata. |
| `scripts/preflight.sh` | Confirms the supported Debian release and architecture without making system changes. |
| `scripts/install-core.sh` | Installs the bundled packages and requests the documented APT dependencies. |
| `scripts/verify-tools.sh` | Checks the baseline build commands and reports common optional tools. |
| `scripts/diagnose-project.sh` | Performs a read-only inventory of an Android project. |

`check-repository.sh` runs the Python manifest cross-check when Python 3 is available. The GitHub Actions workflow installs Python 3 and runs the full validation sequence.

## Inspect an Android project

The project diagnostic script inventories common build files, Android SDK references, and available build commands. It does not execute project code or modify project files.

```bash
bash scripts/diagnose-project.sh /path/to/android-project
```

Review the project's own build script and documentation before running it. Depending on the project, additional components may be required, including:

- Android platform `android.jar`
- D8 or R8
- `zipalign`
- Gradle and Android Gradle Plugin
- Kotlin compiler
- AIDL
- Android NDK or other native toolchains
- Project-specific libraries and resources

These components are not bundled here. Install only the requirements identified by the actual project build configuration.

The bundled AAPT package version is `1:14~beta1-3`. Projects with strict Android resource-tool version requirements should confirm compatibility with this packaged revision before using it in a release build.

## Repository layout

```text
chatgpt-apk-forge/
├── .github/workflows/       # Automated repository validation
├── docs/                    # Package and workflow documentation
├── licenses/                # Copyright and license notices extracted from packages
├── packages/core/           # 12 Debian packages
├── scripts/                 # Validation, preflight, install, and diagnostic scripts
├── AGENTS.md                # Operating rules for compatible coding agents
├── CONTRIBUTING.md          # Contribution and package-update requirements
├── GITHUB_ABOUT.md          # Repository description and recommended topics
├── PROVENANCE.md            # Package origin and authenticity records
├── BUILD_GUIDE.md           # Human-oriented workflow
├── SECURITY.md              # Security, provenance, and installation considerations
├── THIRD_PARTY_NOTICES.md   # Third-party package acknowledgements
├── CHANGELOG.md             # Maintained change history
├── SHA256SUMS               # Package integrity checksums
├── package-manifest.csv     # Tabular package inventory
└── package-manifest.json    # Machine-readable package inventory
```

## Integrity checks

Run the repository validation script at any time:

```bash
bash scripts/check-repository.sh
```

It verifies the expected package set, checks SHA-256 values, compares package names/versions/architectures with the manifest, and checks for executable Debian maintainer scripts in the bundled packages. When Python 3 is available, it also cross-validates the JSON and CSV manifests against each package's control metadata.

**A checksum is an integrity check, not proof of publisher authenticity.** A checksum file stored beside the packages cannot establish that the packages originated from Debian if both the package and checksum file are replaced. For stronger provenance assurance, verify package hashes against Debian's signed repository metadata or obtain the same versions directly from trusted Debian APT. See [`SECURITY.md`](SECURITY.md) and [`PROVENANCE.md`](PROVENANCE.md).

## Automation and development-agent support

`AGENTS.md` defines the required inspection, compatibility, authorization, and reporting process for compatible coding agents. `BUILD_GUIDE.md` provides the same operational sequence for maintainers and developers.

These files provide repository instructions only. They do not grant a tool or service access to the repository, a shell, network connectivity, or administrator privileges.

## Package updates and contributions

Before replacing a package, verify its origin using signed repository metadata, then inspect its Debian control metadata, file contents, maintainer scripts, and copyright notice. Update both manifests and the dependency report, regenerate `SHA256SUMS`, and run the repository checks. See [`CONTRIBUTING.md`](CONTRIBUTING.md), [`MAINTAINER_CHECKLIST.md`](MAINTAINER_CHECKLIST.md), and [`PROVENANCE.md`](PROVENANCE.md).

## Licensing

The bundled `.deb` files are third-party software and retain their respective copyright and licensing terms. Package notices are included under [`licenses/`](licenses/) and summarized in [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md). No single project license is intended to override the terms of the bundled packages.
