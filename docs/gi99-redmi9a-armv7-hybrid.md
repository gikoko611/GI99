# GI99 Redmi 9A ARMv7 Hybrid Compatibility

This branch keeps the upstream application code and its ARM64 implementation intact while preparing an installable build for 32-bit-only Android devices such as the Redmi 9A (Android 10, `armeabi-v7a`).

## What this compatibility build does

- Sets the launcher/app label to **GI99**.
- Keeps the existing Android application ID and upstream feature implementation to avoid breaking internal component references and existing data migrations.
- Keeps the upstream ARM64 PRoot + Alpine runtime unchanged for 64-bit ARM devices.
- Adds small ARMv7 native compatibility launchers so Android's package manager can select the `armeabi-v7a` ABI and install the universal APK on 32-bit-only phones.
- Keeps the existing architecture gate in `SandboxState`: because the bundled Alpine rootfs, PRoot, and mikarun runtime are AArch64-only, Linux sandbox tools correctly report unsupported on ARMv7 instead of crashing or running the wrong binaries.
- Leaves provider-backed AI chat, browser, memory, skills, and file/UI features in the Android app. Voice input uses the available Android speech service or configured remote provider when the on-device native speech runtime is unavailable.

## Important limitation: hybrid is not a built-in Termux bridge yet

The ARMv7 helper executables are deliberate compatibility stubs, not an ARMv7 Linux sandbox and not a Termux command bridge. Shell/Python/Node work can be done in Termux separately. A true in-app Termux bridge still needs a separately permissioned Android intent integration and end-to-end device tests; it is not claimed as implemented by this branch.

Android 10 also does not provide the Android 12+ virtual-display/windowing APIs used by some advanced phone-control flows. Those operations remain dependent on the Android version, Shizuku/ADB grants, and the individual device capability checks.

## Build

GitHub Actions workflow **GI99 Redmi 9A APK** runs on demand and uploads an APK artifact:

1. Open **Actions** in this repository.
2. Select **GI99 Redmi 9A APK**.
3. Choose **Run workflow** on branch `gi99-redmi9a-armv7-hybrid`.
4. Download the `GI99-Redmi9A-<commit>` artifact and extract the APK.

The workflow compiles the ARMv7 compatibility launchers with Android NDK r28c before Gradle packaging. The APK is unsigned debug/test output and can be installed normally after extraction.

## ABI behavior

| Device ABI | App | Bundled Linux sandbox |
|---|---|---|
| `arm64-v8a` | Supported | Original AArch64 runtime |
| `armeabi-v7a` only | Supported | Explicitly unavailable; use Termux separately |
| x86 / x86_64 | Upstream behavior | Depends on upstream native ABI availability |

Do not remove the architecture gate or replace the ARMv7 stubs with AArch64 binaries. Doing so would turn a clear unsupported state into an installation or runtime failure.
