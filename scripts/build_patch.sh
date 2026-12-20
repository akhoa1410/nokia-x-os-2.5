#!/usr/bin/env bash
set -e
BASE=~/nokia-x-os-2.5
VER="${1:-v2.5-final}"
TMP="$BASE/patch_out/tmp_zip"
rm -rf "$TMP" && mkdir -p "$TMP/META-INF/com/google/android" "$TMP/system/app" "$TMP/system/framework" "$TMP/system/fonts" "$TMP/system/etc"

for sub in app framework fonts; do
  [ -d "$BASE/patch_out/ready/$sub" ] && [ "$(ls -A "$BASE/patch_out/ready/$sub")" ] && cp -f "$BASE/patch_out/ready/$sub/"* "$TMP/system/$sub/" || true
done
if [ -d "$BASE/patch_out/ready/media" ] && [ "$(ls -A "$BASE/patch_out/ready/media")" ]; then
  mkdir -p "$TMP/system/media"
  cp -rf "$BASE/patch_out/ready/media/." "$TMP/system/media/"
fi
[ -f "$BASE/patch_out/ready/build.prop" ] && cp -f "$BASE/patch_out/ready/build.prop" "$TMP/system/build.prop"
# Luôn đính kèm system_fonts.xml gốc để an toàn 100% khi nâng cấp từ bất kỳ bản nào
cp -f "$BASE/rom_work/system/etc/system_fonts.xml" "$TMP/system/etc/system_fonts.xml"

UB="$TMP/META-INF/com/google/android/update-binary"
cat << 'SCRIPT' > "$UB"
#!/sbin/sh
OUTFD=$2
ZIPFILE=$3
ui_print() { echo -e "ui_print $1\nui_print" > /proc/self/fd/$OUTFD; }

ui_print "============================================="
ui_print "  Nokia X2 OS 2.5 Final - Patch Update    "
ui_print "  Device: Nokia X2 (RM-1013)                 "
ui_print "  Maintainer: akhoa1410                      "
ui_print "============================================="

mount /system 2>/dev/null || /sbin/busybox mount /system 2>/dev/null || true
if [ ! -f /system/build.prop ]; then
  ui_print "LOI: Khong mount duoc phan vung /system!"
  exit 1
fi

rm -rf /tmp/x2_patch && mkdir -p /tmp/x2_patch
unzip -o "$ZIPFILE" -d /tmp/x2_patch >/dev/null
cp -rf /tmp/x2_patch/system/. /system/
rm -rf /tmp/x2_patch

ui_print "Dang xoa .odex cu va cap quyen 0644..."
SCRIPT

for f in "$TMP"/system/app/*.apk "$TMP"/system/framework/*.apk "$TMP"/system/framework/*.jar; do
  [ -e "$f" ] || continue
  rel="${f#$TMP}"
  odex="${rel%.*}.odex"
  echo "rm -f \"$odex\"" >> "$UB"
  echo "chmod 0644 \"$rel\"" >> "$UB"
done

cat << 'SCRIPT_END' >> "$UB"
chmod 0644 /system/fonts/* 2>/dev/null || true
chmod 0644 /system/etc/system_fonts.xml 2>/dev/null || true
chmod 0644 /system/build.prop 2>/dev/null || true
chmod 0755 /system/media /system/media/audio /system/media/audio/ui 2>/dev/null || true
chmod 0644 /system/media/audio/ui/* 2>/dev/null || true

sync
umount /system 2>/dev/null || /sbin/busybox umount /system 2>/dev/null || true
ui_print "Cai dat Patch Final thanh cong!"
ui_print "Hay Wipe Cache/Dalvik truoc khi Reboot."
exit 0
SCRIPT_END

chmod +x "$UB"
touch "$TMP/META-INF/com/google/android/updater-script"

OUT="$BASE/patch_out/NokiaX2_OS_2.5_Final_Patch_${VER}.zip"
rm -f "$OUT"
cd "$TMP" && zip -r9 "$OUT" META-INF system
sha256sum "$OUT" > "${OUT}.sha256"
rm -rf "$TMP"
echo "Da tao Patch Update ZIP: $OUT"
