# Package Provenance

## Current inventory

The package inventory is based on the Debian control metadata embedded in the 12 `.deb` files included in this repository. The manifests record the package name, version, architecture, dependency declarations, and the `Source`, `Maintainer`, and `Homepage` fields where those fields are present.

## Verification status

The repository includes SHA-256 checksums for the bundled package files and validation scripts that compare package metadata with the manifests. These checks confirm consistency within the repository checkout.

The original signed Debian repository index and release metadata used to obtain the current package files were not included with the supplied package archive. Consequently, the repository does not claim that its local checksums independently establish the original download source or publisher authenticity.

## Recommended process for future package updates

For each package update, maintainers should:

1. Download the package from a trusted Debian repository or another documented upstream source.
2. Record the repository, distribution suite, component, package URL, package version, and retrieval date.
3. Verify the repository's signed `InRelease` metadata and the package hash through the authenticated `Packages` index.
4. Record the verification result and package source in the package manifest or a provenance record.
5. Inspect the package control metadata, contents, maintainer scripts, and copyright notice.
6. Regenerate local checksums only after provenance and package review are complete.

Do not describe a package as publisher-verified solely because it matches `SHA256SUMS` in this repository.
