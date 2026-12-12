# Repository Instructions for Coding Agents

These instructions apply to automated tools and coding agents operating on this repository or using it as a build-environment resource.

## Repository purpose

ChatGPT APK Forge is a focused Debian 13 (`amd64`) package bundle for Android resource compilation (AAPT/AAPT2) and APK signing/verification (`apksigner`). It is not a complete Android SDK or an Android application source project.

## Required operating sequence

1. Read `README.md`, `BUILD_GUIDE.md`, and `SECURITY.md`.
2. Validate the repository with `bash scripts/check-repository.sh`.
3. Validate the host with `bash scripts/preflight.sh`.
4. Inspect `scripts/install-core.sh` and describe the system changes it will make.
5. Obtain explicit user authorization before installing packages, invoking privileged commands, or otherwise changing the host.
6. After installation, run `bash scripts/verify-tools.sh` and record missing commands.
7. Inspect the application project with `bash scripts/diagnose-project.sh <project-directory>`.
8. Read the project's actual build scripts, configuration, and documentation before deciding which additional tools are required.
9. Run only a build command supported by the project files and authorized by the user.
10. Verify the generated artifact and report the exact command, result, and output path.

## Evidence and reporting

- Read package names, versions, architectures, dependencies, and source metadata from the package files and manifests. Do not infer package facts from filenames alone.
- Distinguish tools bundled in this repository from tools installed from APT, tools already present on the host, and project-specific tools that remain unavailable.
- Do not describe the bundle as a complete Android SDK.
- Do not claim that a package was installed, a build succeeded, or an APK was tested unless the relevant command completed and the result was checked.
- When a command fails, report the relevant output and classify the issue: repository integrity, host compatibility, APT/network, missing dependency, compilation, packaging, signing, or runtime testing.

## Security requirements

- Never bypass the Debian 13 or `amd64` compatibility checks.
- Do not add untrusted APT repositories or use unauthenticated package sources to work around dependency errors.
- Treat repository-local SHA-256 checksums as file-integrity checks, not publisher signatures.
- Inspect project scripts before executing them. Treat source projects and their build scripts as untrusted input.
- Never request, expose, upload, or commit private signing keys, passwords, access tokens, or other credentials.
- Do not perform privileged or destructive actions without explicit authorization.
