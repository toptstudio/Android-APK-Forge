# Third-Party Notices

This repository redistributes Debian binary packages for Android build tooling, Android shared libraries, APK signing, and 7-Zip. These package files are third-party software and are not authored by this repository's maintainers.

Package identity and available source metadata are recorded in `package-manifest.csv` and `package-manifest.json`. The `Source`, `Maintainer`, and `Homepage` fields are reproduced from each package's Debian control metadata when present. These fields describe the metadata embedded in the package; they do not independently establish the package's download origin or authenticity.

Package-specific copyright and license notices were extracted from each package's `/usr/share/doc/<package>/copyright` file and are included under `licenses/`. Consult the notice for each package before redistribution or modification. Different packages may be distributed under different licenses.

Upstream project references present in the package metadata include:

- Android platform frameworks: <https://android.googlesource.com/platform/frameworks/base>
- Android platform tools: <https://developer.android.com/studio/releases/platform-tools>
- Android APK signature tools: <https://source.android.com/docs/security/features/apksigning>
- 7-Zip: <https://www.7-zip.org/>

No ownership of Android, Debian, 7-Zip, or other third-party software is claimed by this repository.
