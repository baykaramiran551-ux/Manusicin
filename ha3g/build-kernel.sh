#!/usr/bin/env bash
set -euo pipefail

ROOT="${ROOT:-$PWD/lineage24-ha3g-build}"
JOBS="${JOBS:-$(nproc)}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
mkdir -p "$ROOT/device/samsung" "$ROOT/kernel/samsung"

clone_or_fetch() {
  local url="$1" branch="$2" dest="$3"
  if [[ -d "$dest/.git" ]]; then
    git -C "$dest" fetch --depth=1 origin "$branch"
    git -C "$dest" reset --hard FETCH_HEAD
  else
    git clone --depth=1 --branch "$branch" "$url" "$dest"
  fi
}

clone_or_fetch https://github.com/eightscrow/android_device_samsung_universal5420-common.git lineage-24.0 "$ROOT/device/samsung/universal5420-common"
clone_or_fetch https://github.com/eightscrow/android_kernel_samsung_exynos5420.git lineage-24.0 "$ROOT/kernel/samsung/exynos5420"
cp -a "$SCRIPT_DIR/device/." "$ROOT/device/samsung/ha3g/"
cp "$SCRIPT_DIR/compiler-gcc13.h" "$ROOT/kernel/samsung/exynos5420/include/linux/compiler-gcc13.h"
git -C "$ROOT/kernel/samsung/exynos5420" apply "$SCRIPT_DIR/lineage24-kernel-gcc13.patch"

make -C "$ROOT/kernel/samsung/exynos5420" ARCH=arm CROSS_COMPILE="${CROSS_COMPILE:-arm-linux-gnueabi-}" lineageos_ha3g_defconfig
make -C "$ROOT/kernel/samsung/exynos5420" -j"$JOBS" ARCH=arm CROSS_COMPILE="${CROSS_COMPILE:-arm-linux-gnueabi-}" \
  KCFLAGS='-Wno-error -Wno-error=attributes -Wno-error=array-bounds' zImage

cp "$ROOT/kernel/samsung/exynos5420/arch/arm/boot/zImage" "$ROOT/lineage-24.0-ha3g-zImage"
sha256sum "$ROOT/lineage-24.0-ha3g-zImage"
