# Contributing

Contributions should keep the package set focused, documented, and reproducible.

## Before proposing a package change

1. Confirm that the package is required by the documented AAPT/AAPT2 or APK-signing workflow.
2. Confirm the intended Debian release and architecture.
3. Prefer packages obtained through trusted Debian repositories and retain the relevant source and provenance records.
4. Inspect package control metadata, file contents, and maintainer scripts.
5. Extract and include the package's applicable copyright notice.
6. Update `package-manifest.csv`, `package-manifest.json`, `docs/PACKAGE_DEPENDENCIES.md`, and `THIRD_PARTY_NOTICES.md` as needed.
7. Regenerate `SHA256SUMS`.
8. Run `bash -n scripts/*.sh`, `bash scripts/check-repository.sh`, and `bash scripts/preflight.sh` on a supported host.
9. Update `README.md`, `BUILD_GUIDE.md`, and `SECURITY.md` when behavior, compatibility, or installation impact changes.

## Pull request expectations

A contribution should include:

- A concise description of the technical change and its motivation.
- Package names, versions, architectures, and source metadata for package changes.
- Relevant validation output.
- Known compatibility, security, provenance, or licensing implications.

Do not include application projects, generated APKs, private signing keys, credentials, or unrelated binary tools.
