# APKForge for ChatGPT

**An AI-first, preflighted Android APK build-tools kit for Debian 13 (Trixie) on `amd64` (x86-64).**

APKForge is designed to help ChatGPT and developers understand the available tools, check host compatibility, install the bundled Debian packages, and diagnose an Android project before attempting a build.

> **Important scope:** APKForge is a focused build-tools layer, not a complete Android SDK and not a guarantee that every Android project can be built. It supplies AAPT/AAPT2 and APK signing tools plus their bundled Android-library packages. The installer also requests Java development tools, `zip`, and `unzip` from the configured Debian APT sources. A project may additionally need `android.jar`, D8/R8, `zipalign`, Gradle, Android Gradle Plugin, Kotlin, AIDL, NDK, or project-specific libraries.

## Start here

- **For ChatGPT/AI agents:** read [`START_HERE_FOR_AI.md`](START_HERE_FOR_AI.md) first, then [`AGENTS.md`](AGENTS.md).
- **For humans:** follow the steps below and review [`SECURITY.md`](SECURITY.md) before installation.
- **For exact package facts:** see [`package-manifest.csv`](package-manifest.csv), [`package-manifest.json`](package-manifest.json), and [`PACKAGE_DEPENDENCIES.md`](PACKAGE_DEPENDENCIES.md).

## What is included

| Component | Purpose |
|---|---|
| 12 files in `packages/core/` | Debian packages for AAPT/AAPT2, APK signing, and their declared Android-library dependency chain |
| `scripts/check-repository.sh` | Validates package count, SHA-256 hashes, and each `.deb` file's actual control metadata against the manifest |
| `scripts/preflight.sh` | Performs the repository checks and confirms Debian 13 `amd64` compatibility without installing anything |
| `scripts/install-core.sh` | Prompts before using APT to install the local packages and Java/ZIP build utilities |
| `scripts/verify-tools.sh` | Checks the installed core commands and reports common optional Android tools |
| `scripts/diagnose-project.sh` | Read-only scan of a supplied project folder for build files, SDK clues, and available tools |
| `START_HERE_FOR_AI.md`, `AGENTS.md` | Fast, explicit operating instructions for AI coding agents |
| `CHATGPT_USAGE_PROMPT.md` | Copy/paste prompt for a future ChatGPT build session |

## Supported host

- Debian GNU/Linux 13 (Trixie)
- `amd64` / x86-64
- `dpkg` and APT
- APT network access to trusted configured repositories for system dependencies
- Administrator access for installation

These `.deb` files are Linux packages. **Do not install them on Android itself, Termux, Alpine, Ubuntu, Debian 12, ARM64, Windows, or macOS.** Do not force installation on an unsupported host.

## Recommended workflow

Run commands from the repository root:

```bash
# 1. Inspect package integrity and host compatibility. No installation occurs.
bash scripts/preflight.sh

# 2. Install only after reviewing the plan and approving the prompt.
bash scripts/install-core.sh

# 3. Verify installed commands.
bash scripts/verify-tools.sh

# 4. Inspect an Android source project (read-only).
bash scripts/diagnose-project.sh /path/to/your/project
```

The installer asks for confirmation. To run it non-interactively after explicitly authorizing installation, use:

```bash
bash scripts/install-core.sh --yes
```

The installer elevates with `sudo` when needed. It runs `apt-get update`, installs the 12 local `.deb` files, and asks APT to resolve dependencies from the host's configured repositories. It also requests `default-jdk`, `zip`, and `unzip`; these are not bundled in this repository.

## Package selection

The repository retains 12 packages from the supplied package collection. `7zip` is deliberately retained because the bundled `android-libbacktrace` package declares it as a dependency. Two original packages were excluded from the standard set:

- `android-libandroidfw-dev`: development headers; not needed for the ordinary AAPT/AAPT2 runtime toolchain.
- `split-select`: split-APK selection utility; not required for the standard single-APK workflow described here.

See the manifest and dependency report for package versions and declared dependencies extracted from the actual `.deb` files.

## Integrity and security

```bash
bash scripts/check-repository.sh
sha256sum -c SHA256SUMS
```

The checksums detect accidental corruption relative to the checksum file in this Git checkout. They do **not** independently prove Debian publisher authenticity if an attacker changes both a package and its checksum. For stronger provenance, verify package hashes against Debian's signed repository metadata or obtain the same package versions directly through trusted Debian APT. Read [`SECURITY.md`](SECURITY.md) before installing.

The installer changes the host system and requires administrator privileges. Never commit personal APK signing keystores, passwords, tokens, or private keys to this repository.

## Important limitations

- No project is built automatically just by installing APKForge. A project must be inspected and its own build command run.
- The bundle does not contain a full Android SDK, Android platform `android.jar`, Gradle, Android Gradle Plugin, Kotlin, NDK, D8/R8, `zipalign`, or emulator.
- The exact extra requirements depend on the project's build script and source tree. `diagnose-project.sh` is a quick inventory, not a replacement for reading the build files.
- ChatGPT needs a session/tool environment that can access the repository files and run Linux shell commands. A paid plan alone does not guarantee that capability, network access, or administrator permission.
- No toolchain can promise a flawless build on every host or for every project. The scripts are designed to detect common incompatibilities early and report specific blockers instead of guessing.

## GitHub upload

Upload the **contents** of this folder to the root of a GitHub repository, keeping the directory structure unchanged. Do not upload private signing material or unrelated application projects into this tools repository.
