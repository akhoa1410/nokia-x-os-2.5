#!/usr/bin/env bash
set -e
BASE="$HOME/nokia-x-os-2.5"
BT=$(ls -d "$HOME"/Android/Sdk/build-tools/* | sort -V | tail -n 1)
cd "$BASE"

echo "=== [1/5] Build 2 APK viet moi chuan API 18 ==="
bash scripts/build_native_api18.sh WP81Launcher
bash scripts/build_native_api18.sh WP81Settings

for apk in native_apps/WP81Launcher/WP81Launcher.apk native_apps/WP81Settings/WP81Settings.apk; do
  python3 -c "import zipfile,sys; d=zipfile.ZipFile('$apk').read('classes.dex')[:8]; assert d==b'dex\n035\x00', f'LOI DEX {d}'; print('DEX 035 OK:', '$apk')"
  "$BT/apksigner" verify --verbose "$apk" | grep -q "Verified using v1 scheme (JAR signing): true"
  "$BT/zipalign" -c -v 4 "$apk" >/dev/null
done

mkdir -p patch_out/ready/app patch_out/ready/framework
cp -f native_apps/WP81Launcher/WP81Launcher.apk patch_out/ready/app/Launcher.apk
cp -f native_apps/WP81Settings/WP81Settings.apk patch_out/ready/app/WP81Settings.apk

echo "=== [2/5] Build cac APK he thong vua sua (SystemUI, Keyguard & Glance neu co) ==="
SYS_APPS="SystemUI Keyguard"
for extra in decompiled/*[Gg]lance* decompiled/*[Ss]tandby* decompiled/*[Pp]eek*; do
  [ -d "$extra" ] && SYS_APPS="$SYS_APPS $(basename "$extra")"
done

for app in $SYS_APPS; do
  [ -d "decompiled/$app" ] || continue
  echo "--- Building $app.apk ---"
  java -jar tools/apktool.jar b -c "decompiled/$app" -o "patch_out/${app}_raw.apk"
  "$BT/zipalign" -f 4 "patch_out/${app}_raw.apk" "patch_out/ready/app/${app}.apk"
  "$BT/zipalign" -c -v 4 "patch_out/ready/app/${app}.apk" >/dev/null && echo "$app.apk: zipalign OK"
done

echo "=== [3/5] Kiem dinh an toan Font & chan loi libskia.so ==="
rm -f patch_out/ready/etc/system_fonts.xml
rmdir patch_out/ready/etc 2>/dev/null || true
python3 - << 'PY'
import glob, sys
files = sorted(glob.glob('patch_out/ready/fonts/*.ttf'))
bad = [p for p in files if open(p,'rb').read()[:4] not in (b'\x00\x01\x00\x00', b'true') or b'fvar' in open(p,'rb').read()[:4096]]
print(f"Font Static TTF OK: {len(files)} tep, loi={len(bad)}")
if bad: print("LOI:", bad); sys.exit(1)
PY

echo "=== [4/5] Dong bo sach ma nguon vua sua sang src_mod/ ==="
for app in $SYS_APPS; do
  [ -d "decompiled/$app" ] || continue
  for f in $(find "decompiled/$app" -type f -mmin -480 -not -path "*/build/*" -not -path "*/dist/*"); do
    dest="src_mod/${f#decompiled/}"
    mkdir -p "$(dirname "$dest")"
    cp "$f" "$dest"
  done
done

echo "=== [5/5] Dong goi Patch Update 4 ==="
bash scripts/build_patch.sh v2.5-update4
ls -lh patch_out/NokiaX2_OS_2.5_Update4_Patch_v2.5-update4.zip*
