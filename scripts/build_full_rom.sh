#!/usr/bin/env bash
set -e
BASE=~/nokia-x-os-2.5
VER="${1:-v2.5-final}"
TMP="$BASE/full_out/tmp_rom"
STAGE="$BASE/full_out/system_stage"

rm -rf "$TMP" "$STAGE"
mkdir -p "$TMP/META-INF/com/google/android"

# Dựng bản sao system tạm để không làm bẩn thư mục nền rom_work/
cp -a "$BASE/rom_work/system" "$STAGE"

for sub in app framework fonts; do
  [ -d "$BASE/patch_out/ready/$sub" ] && [ "$(ls -A "$BASE/patch_out/ready/$sub")" ] && cp -f "$BASE/patch_out/ready/$sub/"* "$STAGE/$sub/" || true
done
if [ -d "$BASE/patch_out/ready/media" ] && [ "$(ls -A "$BASE/patch_out/ready/media")" ]; then
  mkdir -p "$STAGE/media"
  cp -rf "$BASE/patch_out/ready/media/." "$STAGE/media/"
fi
[ -f "$BASE/patch_out/ready/build.prop" ] && cp -f "$BASE/patch_out/ready/build.prop" "$STAGE/build.prop"
# Đảm bảo system_fonts.xml luôn là bản gốc an toàn
cp -f "$BASE/rom_work/system/etc/system_fonts.xml" "$STAGE/etc/system_fonts.xml"

# Nén kèm --owner=0 --group=0 để giải nén trên TWRP giữ trọn symlink và chủ sở hữu root:root
tar --owner=0 --group=0 -czf "$TMP/system.tar.gz" -C "$STAGE" .
cp "$BASE/rom_work/boot.img" "$TMP/boot.img"

UB="$TMP/META-INF/com/google/android/update-binary"
cat << 'SCRIPT' > "$UB"
#!/sbin/sh
OUTFD=$2
ZIPFILE=$3
ui_print() { echo -e "ui_print $1\nui_print" > /proc/self/fd/$OUTFD; }

ui_print "============================================="
ui_print "  Nokia X2 OS 2.5 Final - FULL ROM        "
ui_print "  Device: Nokia X2 (RM-1013, Android 4.3)    "
ui_print "  Maintainer: akhoa1410 (Unofficial)         "
ui_print "============================================="

mount /system 2>/dev/null || /sbin/busybox mount /system 2>/dev/null || true
ui_print "Dang don sach phan vung /system cu..."
rm -rf /system/*

ui_print "Dang giai nen Nokia X2 OS 2.5 Final..."
unzip -p "$ZIPFILE" system.tar.gz | tar -xzf - -C /system

ui_print "Dang dat lai quyen he thong..."
chmod 0755 /system/bin/* /system/xbin/* 2>/dev/null || true
chmod 0644 /system/app/*.apk /system/framework/*.apk /system/framework/*.jar /system/fonts/* /system/etc/system_fonts.xml /system/build.prop 2>/dev/null || true
chmod 0755 /system/media /system/media/audio /system/media/audio/ui 2>/dev/null || true
chmod 0644 /system/media/audio/ui/* 2>/dev/null || true

ui_print "Dang nap boot.img..."
BOOT_DEV=$(find /dev/block/platform -name "boot" 2>/dev/null | head -n 1)
if [ -n "$BOOT_DEV" ]; then
  unzip -p "$ZIPFILE" boot.img | dd of="$BOOT_DEV" bs=4096
else
  ui_print "Canh bao: Khong tim thay phan vung boot, giu nguyen boot hien tai."
fi

sync
umount /system 2>/dev/null || /sbin/busybox umount /system 2>/dev/null || true
ui_print "Cai dat Full ROM hoan tat!"
ui_print "Khoi dong lai de trai nghiem Nokia X2 OS 2.5 Final."
exit 0
SCRIPT

chmod +x "$UB"
touch "$TMP/META-INF/com/google/android/updater-script"

OUT="$BASE/full_out/NokiaX2_OS_2.5_Final_FullROM_${VER}_RM1013_akhoa1410.zip"
rm -f "$OUT"
cd "$TMP" && zip -r0 "$OUT" META-INF system.tar.gz boot.img
sha256sum "$OUT" > "${OUT}.sha256"
rm -rf "$TMP" "$STAGE"
echo "Da dong goi Full ROM ZIP: $OUT"
