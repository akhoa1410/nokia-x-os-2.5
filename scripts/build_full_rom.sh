#!/usr/bin/env bash
set -e
BASE=~/nokia-x-os-2.5
VER="${1:-v2.5.0}"
TMP="$BASE/full_out/tmp_rom"
rm -rf "$TMP" && mkdir -p "$TMP/META-INF/com/google/android"

for sub in app framework fonts etc; do
  [ -d "$BASE/patch_out/ready/$sub" ] && [ "$(ls -A "$BASE/patch_out/ready/$sub")" ] && cp -f "$BASE/patch_out/ready/$sub/"* "$BASE/rom_work/system/$sub/" || true
done
[ -f "$BASE/patch_out/ready/build.prop" ] && cp -f "$BASE/patch_out/ready/build.prop" "$BASE/rom_work/system/build.prop"

tar -czf "$TMP/system.tar.gz" -C "$BASE/rom_work/system" .
cp "$BASE/rom_work/boot.img" "$TMP/boot.img"

UB="$TMP/META-INF/com/google/android/update-binary"
cat << 'SCRIPT' > "$UB"
#!/sbin/sh
OUTFD=$2
ZIPFILE=$3
ui_print() { echo -e "ui_print $1\nui_print" > /proc/self/fd/$OUTFD; }

ui_print "========================================="
ui_print "  Nokia X OS 2.5 Unofficial (RM-1013)    "
ui_print "  Maintainer: akhoa1410                  "
ui_print "========================================="

mount /system 2>/dev/null || /sbin/busybox mount /system 2>/dev/null || true
ui_print "Dang don sach phan vung /system cu..."
rm -rf /system/*

ui_print "Dang giai nen Nokia X OS 2.5 vao /system..."
unzip -p "$ZIPFILE" system.tar.gz | tar -xzf - -C /system

ui_print "Dang dat lai quyen he thong..."
chmod 0755 /system/bin/* /system/xbin/* 2>/dev/null || true
chmod 0644 /system/app/* /system/framework/* /system/fonts/* /system/build.prop 2>/dev/null || true

ui_print "Dang nap boot.img..."
BOOT_DEV=$(find /dev/block/platform -name "boot" 2>/dev/null | head -n 1)
if [ -n "$BOOT_DEV" ]; then
  unzip -p "$ZIPFILE" boot.img | dd of="$BOOT_DEV" bs=4096
else
  ui_print "Canh bao: Khong tim thay phan vung boot, giu nguyen boot hien tai."
fi

umount /system 2>/dev/null || /sbin/busybox umount /system 2>/dev/null || true
ui_print "Cai dat hoan tat! Khoi dong lai de trai nghiem Nokia X OS 2.5."
exit 0
SCRIPT

chmod +x "$UB"
touch "$TMP/META-INF/com/google/android/updater-script"

OUT="$BASE/full_out/NokiaX_OS_${VER}_Unofficial_akhoa1410_RM1013.zip"
rm -f "$OUT"
cd "$TMP" && zip -r0 "$OUT" META-INF system.tar.gz boot.img
sha256sum "$OUT" > "${OUT}.sha256"
rm -rf "$TMP"
echo "Da dong goi Full ROM: $OUT"
