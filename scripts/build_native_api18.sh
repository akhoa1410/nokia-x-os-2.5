#!/usr/bin/env bash
set -e

APP_NAME="$1"
if [ -z "$APP_NAME" ]; then
  echo "Cach dung: bash scripts/build_native_api18.sh <WP81Launcher|WP81Settings>"
  exit 1
fi

BASE="$HOME/nokia-x-os-2.5"
SDK="$HOME/Android/Sdk"
ANDROID_JAR="$SDK/platforms/android-18/android.jar"
BT=$(ls -d "$SDK"/build-tools/* 2>/dev/null | sort -V | tail -n 1)

APP_DIR="$BASE/native_apps/$APP_NAME"
MAIN="$APP_DIR/app/src/main"
BUILD="$APP_DIR/build_direct"
OUT_APK="$APP_DIR/${APP_NAME}.apk"
KS="$BASE/tools/wp81_release.keystore"

[ -f "$ANDROID_JAR" ] || { echo "LOI: Khong thay $ANDROID_JAR"; exit 1; }
[ -d "$BT" ] || { echo "LOI: Khong thay build-tools trong $SDK/build-tools/"; exit 1; }
[ -f "$MAIN/AndroidManifest.xml" ] || { echo "LOI: Khong thay $MAIN/AndroidManifest.xml"; exit 1; }

# 1. Tao keystore ky APK (chi tao 1 lan duy nhat)
mkdir -p "$BASE/tools"
if [ ! -f "$KS" ]; then
  keytool -genkeypair -v -keystore "$KS" -storepass nokiax25 -keypass nokiax25 \
    -alias akhoa1410 -keyalg RSA -keysize 2048 -validity 10000 \
    -dname "CN=akhoa1410, OU=NokiaX2OS25, O=Unofficial, L=HCMC, S=VN, C=VN" >/dev/null 2>&1
fi

rm -rf "$BUILD" "$OUT_APK"
mkdir -p "$BUILD/gen" "$BUILD/classes" "$BUILD/dex"

echo "=== [$APP_NAME] 1/5 Sinh R.java tu tai nguyen ==="
"$BT/aapt" package -f -m -J "$BUILD/gen" -S "$MAIN/res" -M "$MAIN/AndroidManifest.xml" -I "$ANDROID_JAR"

echo "=== [$APP_NAME] 2/5 Bien dich Java (target 1.8 / API 18) ==="
find "$MAIN/java" "$BUILD/gen" -name "*.java" > "$BUILD/sources.list"
javac -encoding UTF-8 -source 1.8 -target 1.8 -bootclasspath "$ANDROID_JAR" -classpath "$ANDROID_JAR" \
  -d "$BUILD/classes" @"$BUILD/sources.list"

echo "=== [$APP_NAME] 3/5 Chuyen sang classes.dex (DEX 035 - API 18) ==="
jar cf "$BUILD/classes.jar" -C "$BUILD/classes" .
"$BT/d8" --min-api 18 --lib "$ANDROID_JAR" --output "$BUILD/dex" "$BUILD/classes.jar"

echo "=== [$APP_NAME] 4/5 Dong goi tai nguyen & classes.dex ==="
ASSETS_ARGS=()
[ -d "$MAIN/assets" ] && ASSETS_ARGS=(-A "$MAIN/assets")
"$BT/aapt" package -f -M "$MAIN/AndroidManifest.xml" -S "$MAIN/res" "${ASSETS_ARGS[@]}" \
  -I "$ANDROID_JAR" -F "$BUILD/unaligned.apk"
zip -q -j "$BUILD/unaligned.apk" "$BUILD/dex/classes.dex"

echo "=== [$APP_NAME] 5/5 Zipalign & ky v1 JAR cho Android 4.3 ==="
"$BT/zipalign" -f 4 "$BUILD/unaligned.apk" "$BUILD/aligned.apk"
"$BT/apksigner" sign --v1-signing-enabled true --v2-signing-enabled false \
  --ks "$KS" --ks-key-alias akhoa1410 --ks-pass pass:nokiax25 --key-pass pass:nokiax25 \
  --out "$OUT_APK" "$BUILD/aligned.apk"

ls -lh "$OUT_APK"
