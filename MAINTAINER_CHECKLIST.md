# Maintainer Checklist

Use this checklist whenever adding, replacing, or removing a Debian package.

- [ ] Confirm the package is required by the documented build-tool scope.
- [ ] Confirm Debian release and architecture compatibility.
- [ ] Record the package origin and verify it against trusted signed repository metadata where possible.
- [ ] Inspect `Package`, `Version`, `Architecture`, `Source`, `Maintainer`, `Homepage`, `Depends`, and `Description` fields.
- [ ] Inspect package contents with `dpkg-deb -c`.
- [ ] Extract and review `preinst`, `postinst`, `prerm`, and `postrm`, if present.
- [ ] Extract `/usr/share/doc/<package>/copyright` into `licenses/`.
- [ ] Update both package manifests and the dependency report.
- [ ] Update the installer package count and verification expectations if the package set changes.
- [ ] Regenerate `SHA256SUMS` from the package files.
- [ ] Run `bash -n scripts/*.sh` and `bash scripts/check-repository.sh`.
- [ ] Run `bash scripts/preflight.sh` on Debian 13 `amd64`.
- [ ] Review documentation, security notes, third-party terms, and CI results before merging.
- [ ] Confirm no private keys, credentials, application source archives, or generated APKs are staged.
