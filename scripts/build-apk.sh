#!/usr/bin/env bash
# Bungkus PWA jadi APK (Capacitor). SKIP_GRADLE=1 untuk cek langkah persiapan saja.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
OUT="${OUT:-$ROOT/.apkbuild}"
rm -rf "$OUT" && mkdir -p "$OUT/www" && cd "$OUT"
cp "$ROOT"/index.html www/app.html && cp "$ROOT"/apk/loader.html www/index.html # pemuat dengan pembaruan otomatis
cp "$ROOT"/manifest.webmanifest "$ROOT"/icon-*.png "$ROOT"/apple-touch-icon.png www/
cat > package.json <<'J'
{"name":"ayas-playground-apk","version":"1.0.0","private":true}
J
npm i --no-audit --no-fund @capacitor/core@6 @capacitor/cli@6 @capacitor/android@6
cat > capacitor.config.json <<'J'
{"appId":"com.urchillguy.ayasplayground","appName":"Aya's Playground","webDir":"www","backgroundColor":"#fff8e8","android":{"allowMixedContent":false}}
J
npx cap add android
cd android
# ikon: pakai PNG biasa, buang adaptive-icon bawaan Capacitor
rm -rf app/src/main/res/mipmap-anydpi-v26
python3 - <<'P'
from PIL import Image
import os
src=Image.open(os.environ.get('ICON','../../icon-512.png')).convert('RGBA')
for d,s in {'mdpi':48,'hdpi':72,'xhdpi':96,'xxhdpi':144,'xxxhdpi':192}.items():
    p=f'app/src/main/res/mipmap-{d}'
    os.makedirs(p,exist_ok=True)
    im=src.resize((s,s),Image.LANCZOS)
    for n in('ic_launcher.png','ic_launcher_round.png'): im.save(f'{p}/{n}')
    f=f'{p}/ic_launcher_foreground.png'
    if os.path.exists(f): os.remove(f)
P
# izin kamera supaya tombol "Dari foto" bisa membuka kamera
grep -q 'android.permission.CAMERA' app/src/main/AndroidManifest.xml || sed -i 's#</manifest>#    <uses-permission android:name="android.permission.CAMERA" />\n</manifest>#' app/src/main/AndroidManifest.xml
# kunci tetap + nomor versi naik, supaya APK baru bisa menimpa yang lama tanpa uninstall (gambar anak tidak hilang)
sed -i -E "s/versionCode [0-9]+/versionCode ${BUILD_NO:-1}/; s/versionName \"[^\"]*\"/versionName \"0.5.${BUILD_NO:-1}\"/" app/build.gradle
cat >> app/build.gradle <<G

android {
    signingConfigs {
        debug {
            storeFile file("$ROOT/android-signing/debug.keystore")
            storePassword "android"
            keyAlias "androiddebugkey"
            keyPassword "android"
        }
    }
}
G
if [ "${SKIP_GRADLE:-0}" = "1" ]; then echo "SKIP_GRADLE: persiapan selesai"; exit 0; fi
chmod +x gradlew && ./gradlew --no-daemon assembleDebug
cp app/build/outputs/apk/debug/app-debug.apk "$ROOT/Ayas-Playground.apk"
echo "APK: $ROOT/Ayas-Playground.apk"
