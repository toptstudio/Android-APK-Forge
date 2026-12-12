# Package Dependency Reference

The dependency strings below are read from the Debian control metadata inside each bundled `.deb` file. They are package declarations, not a complete list of all packages that APT may install. APT resolves additional system dependencies against the host's configured repositories.

| Package | Version | Architecture | Declared dependencies |
|---|---|---|---|
| `7zip` | `25.01+dfsg-1~deb13u2` | `amd64` | libc6 (>= 2.34), libgcc-s1 (>= 3.0), libstdc++6 (>= 14) |
| `aapt` | `1:14~beta1-3` | `amd64` | android-libaapt, android-libandroidfw, android-libbase (>= 34.0.5), android-libutils (>= 34.0.5), libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13.1) |
| `android-libaapt` | `1:14~beta1-3` | `amd64` | android-libandroidfw, android-libbase (>= 34.0.5), android-liblog (>= 34.0.5), android-libutils (>= 34.0.5), libc6 (>= 2.38), libexpat1 (>= 2.0.1), libgcc-s1 (>= 3.0), libpng16-16t64 (>= 1.6.2), libprotobuf32t64 (>= 3.21.12), libstdc++6 (>= 13.1), zlib1g (>= 1:1.1.4) |
| `android-libandroidfw` | `1:14~beta1-3` | `amd64` | android-libbase (>= 34.0.5), android-liblog (>= 34.0.5), android-libutils (>= 1:34), android-libziparchive (>= 34.0.5), libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13.1), zlib1g (>= 1:1.1.4) |
| `android-libbacktrace` | `1:34.0.5-12` | `amd64` | android-libbase (= 1:34.0.5-12), android-liblog (>= 34.0.5), libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13), 7zip |
| `android-libbase` | `1:34.0.5-12` | `amd64` | android-liblog (= 1:34.0.5-12), libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13.1) |
| `android-libcutils` | `1:34.0.5-12` | `amd64` | android-libbase (= 1:34.0.5-12), android-liblog (>= 34.0.5), libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13.1), libbsd0 |
| `android-liblog` | `1:34.0.5-12` | `amd64` | libc6 (>= 2.38), libgcc-s1 (>= 3.0), libstdc++6 (>= 13) |
| `android-libutils` | `1:34.0.5-12` | `amd64` | android-libbacktrace (= 1:34.0.5-12), android-libcutils (= 1:34.0.5-12), android-liblog (>= 34.0.5), libc6 (>= 2.34), libgcc-s1 (>= 3.0), libstdc++6 (>= 13.1) |
| `android-libziparchive` | `1:34.0.5-12` | `amd64` | android-libbase (= 1:34.0.5-12), android-liblog (>= 34.0.5), libc6 (>= 2.33), libgcc-s1 (>= 3.0), libstdc++6 (>= 13), zlib1g (>= 1:1.1.4) |
| `apksigner` | `35.0.2-1` | `all` | default-jre \| java8-runtime \| java9-runtime \| java10-runtime \| java11-runtime, libapksig-java (>= 35.0.2-1) |
| `libapksig-java` | `35.0.2-1` | `all` | — |

## Additional APT packages

The installer also requests `default-jdk`, `zip`, and `unzip` from configured APT repositories. These packages are not bundled in this repository.

## Runtime commands supplied by the bundle

- `aapt`
- `aapt2`
- `apksigner`

Package names, versions, architectures, source metadata, and full dependency declarations are available in `package-manifest.json` and `package-manifest.csv`.
