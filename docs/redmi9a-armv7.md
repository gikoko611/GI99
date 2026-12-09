# GI99 on Redmi 9A (Android 10 / ARMv7)

This compatibility branch keeps the original Android application and its cloud-backed features while producing a 32-bit ARM APK.

## Build

The GitHub Actions workflow `.github/workflows/gi99-armv7.yml` runs on pushes to this branch and can also be started manually. It runs the app unit tests, builds the debug APK with `-ParmV7Compat=true`, checks that the APK has Android API 29 minimum support and contains no ARM64 native libraries, then uploads `GI99-Android10-ARMv7.apk` as a workflow artifact.

## Compatibility profile

- App display name: GI99.
- Minimum Android: 10 (API 29).
- Native ABI packaging: `armeabi-v7a`.
- Cloud AI, provider/API configuration, chat UI and other Android/JVM features are retained from upstream.
- Offline speech recognition is intentionally not included in this device profile, as requested.
- The bundled Linux sandbox is ARM64-only upstream. It is not repackaged as ARMv7; sandbox execution remains unavailable on this 32-bit device. This does not disable cloud chat or other non-sandbox app capabilities.
- Phone automation remains subject to Android 10 permissions, Shizuku/ADB availability, OEM restrictions and the permissions the user grants.

This profile does not claim every upstream feature can run on a 32-bit Android 10 device. Features requiring ARM64 native executables, Android 12+ virtual-display APIs, or privileged system access need a separate compatible implementation.
