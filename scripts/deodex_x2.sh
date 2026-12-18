#!/usr/bin/env bash
set -e
BASE=~/nokia-x-os-2.5
FW="$BASE/rom_work/system/framework"
APP="$BASE/rom_work/system/app"
TMP="$BASE/tools/tmp_deodex"
FAILED=()

rm -rf "$TMP" && mkdir -p "$TMP"

add_dex() {
  local target="$1"
  local dex="$2"
  if zip -qj "$target" "$dex" 2>/dev/null; then
    return 0
  fi
  echo "   [Fallback] Dung Python zipfile cho $(basename "$target")..."
  python3 - "$target" "$dex" << 'PY'
import sys, zipfile
apk, dex = sys.argv[1], sys.argv[2]
with zipfile.ZipFile(apk, 'a', compression=zipfile.ZIP_DEFLATED) as zf:
    zf.write(dex, 'classes.dex')
PY
}

has_dex() {
  python3 - "$1" << 'PY' 2>/dev/null
import sys, zipfile
with zipfile.ZipFile(sys.argv[1], 'r') as zf:
    sys.exit(0 if 'classes.dex' in zf.namelist() else 1)
PY
}

deodex_one() {
  local odex="$1"
  local target="$2"
  local label
  label=$(basename "$target")

  if has_dex "$target"; then
    echo "-> $label (da co classes.dex, bo qua)"
    return 0
  fi

  echo "-> $label"
  rm -rf "$TMP/smali" "$TMP/classes.dex"
  if baksmali deodex -a 18 -d "$FW" "$odex" -o "$TMP/smali" \
     && smali assemble -a 18 "$TMP/smali" -o "$TMP/classes.dex" \
     && add_dex "$target" "$TMP/classes.dex"; then
    return 0
  else
    echo "   [CANH BAO] Bo qua $label, giu nguyen file .odex goc."
    FAILED+=("$odex")
    return 0
  fi
}

echo "=== 1. Deodex /system/framework ==="
for odex in "$FW"/*.odex; do
  [ -e "$odex" ] || continue
  name=$(basename "$odex" .odex)
  target=""
  [ -f "$FW/$name.jar" ] && target="$FW/$name.jar"
  [ -f "$FW/$name.apk" ] && target="$FW/$name.apk"
  [ -z "$target" ] && continue
  deodex_one "$odex" "$target"
done

echo "=== 2. Deodex /system/app ==="
for odex in "$APP"/*.odex; do
  [ -e "$odex" ] || continue
  name=$(basename "$odex" .odex)
  [ -f "$APP/$name.apk" ] || continue
  deodex_one "$odex" "$APP/$name.apk"
done

echo "=== 3. Don dep cac file .odex da gop thanh cong ==="
for dir in "$FW" "$APP"; do
  for odex in "$dir"/*.odex; do
    [ -e "$odex" ] || continue
    name=$(basename "$odex" .odex)
    target=""
    [ -f "$dir/$name.jar" ] && target="$dir/$name.jar"
    [ -f "$dir/$name.apk" ] && target="$dir/$name.apk"
    if [ -n "$target" ] && has_dex "$target"; then
      rm -f "$odex"
    fi
  done
done

rm -rf "$TMP"
echo "Hoan tat Deodex Stock 2.1!"
if [ ${#FAILED[@]} -gt 0 ]; then
  echo "Cac file giu nguyen Odex (van hoat dong binh thuong): ${FAILED[*]}"
fi
