#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
NDK="${ANDROID_NDK_HOME:-${ANDROID_HOME:-}/ndk/28.2.13676358}"
TOOLCHAIN="$NDK/toolchains/llvm/prebuilt/linux-x86_64/bin"
CC="$TOOLCHAIN/armv7a-linux-androideabi29-clang"
OUT="$ROOT/app/src/main/jniLibs/armeabi-v7a"

if [[ ! -x "$CC" ]]; then
  echo "Android NDK r28c not found: $CC" >&2
  echo "Install ndk;28.2.13676358 and set ANDROID_HOME or ANDROID_NDK_HOME." >&2
  exit 2
fi

mkdir -p "$OUT"
for name in libmikarun.so libproot.so libproot_loader.so; do
  "$CC" -O2 -fPIE -pie -Wl,-z,noexecstack -Wl,-z,max-page-size=16384 \
    "$ROOT/tools/android/armv7-unavailable.c" -o "$OUT/$name"
  chmod 0755 "$OUT/$name"
  echo "ARMv7 compatibility helper: $OUT/$name"
done

echo "ARMv7 compatibility helpers ready. The app's runtime ABI gate keeps the AArch64 sandbox disabled."
