# Build Scope

Android APK Forge supplies a limited set of Debian packages for two Android build stages:

1. **Resource compilation and packaging:** `aapt` and `aapt2` from the bundled Debian `aapt` package, together with the required Android shared libraries.
2. **APK signing and verification:** `apksigner` and its Java library dependency.

The installer also requests a JDK, `zip`, and `unzip` from the host's configured APT repositories.

The bundle does not include a complete Android SDK, an Android platform image or `android.jar`, D8/R8, `zipalign`, Gradle, Android Gradle Plugin, Kotlin compiler, AIDL, NDK, emulator, or ADB. A project may supply some of these components itself or require them from another trusted source.

The available commands are not sufficient by themselves to compile every Java, Kotlin, native, or Gradle-based Android application. Determine the actual requirements by inspecting each project's build configuration.
