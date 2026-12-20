#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BUILD_DIR="${BUILD_DIR:-$SCRIPT_DIR/lineage24-ha3g-build}"
OUT_DIR="$BUILD_DIR/boot-image"
KERNEL="$BUILD_DIR/lineage-24.0-ha3g-zImage"
RAMDISK_DIR="$OUT_DIR/ramdisk"
RAMDISK="$OUT_DIR/ramdisk.cpio.gz"
MKBOOTIMG="$OUT_DIR/mkbootimg.py"
OUT="$BUILD_DIR/lineage-24.0-ha3g-experimental-boot.img"

mkdir -p "$RAMDISK_DIR" "$OUT_DIR"
cp "$SCRIPT_DIR/device/ramdisk/etc/init.baseband.rc" "$RAMDISK_DIR/init.baseband.rc"
cat > "$RAMDISK_DIR/init" <<'EOF'
#!/system/bin/sh
# Experimental ha3g ramdisk placeholder. A complete Android init/vendor ramdisk is required for boot.
mount -t proc none /proc 2>/dev/null || true
mount -t sysfs none /sys 2>/dev/null || true
exec /system/bin/init
EOF
chmod 0750 "$RAMDISK_DIR/init"
( cd "$RAMDISK_DIR" && find . -print | cpio -o -H newc --quiet | gzip -9 ) > "$RAMDISK"

# Use the legacy format required by the Note 3-era boot header; modern mkbootimg
# imports GKI-only modules that are not present in this standalone packaging job.
curl -fsSL 'https://android.googlesource.com/platform/system/tools/mkbootimg/+/9c46d9eee9a1b469ccf46db917ac78fc9f0fdaf1/mkbootimg.py?format=TEXT' | base64 -d > "$MKBOOTIMG"
chmod +x "$MKBOOTIMG"
python3 "$MKBOOTIMG" \
  --kernel "$KERNEL" \
  --ramdisk "$RAMDISK" \
  --base 0x10000000 \
  --kernel_offset 0x00008000 \
  --ramdisk_offset 0x01000000 \
  --second_offset 0x00f00000 \
  --tags_offset 0x00000100 \
  --pagesize 2048 \
  --cmdline 'console=ttySAC2,115200n8 androidboot.hardware=universal5420' \
  --output "$OUT"

sha256sum "$OUT" > "$OUT.sha256"
printf 'Created experimental boot image: %s\n' "$OUT"
