#!/usr/bin/env bash
# Prova di avvio su emulatore Android (usata in CI).
# Controlla che l'APK si installi, che la pagina si carichi senza permesso Internet
# e che l'app riconosca di girare come app Android (salvataggio "su questo telefono").
set -u
APK="${1:-out/Finance-Track.apk}"
PKG=app.financetrack
# Gli avvisi di sistema dell'emulatore (es. "Pixel Launcher isn't responding") coprirebbero l'app.
# Se si blocca Finance-Track la prova fallisce comunque, perché il testo atteso non compare.
adb shell settings put global hide_error_dialogs 1
adb install -r "$APK" || exit 1
echo "--- permessi concessi all'app"
adb shell dumpsys package "$PKG" | grep -i "permission" || true
if adb shell dumpsys package "$PKG" | grep -q "android.permission.INTERNET"; then
  echo "::error::L'app installata ha il permesso INTERNET"; exit 1
fi
adb logcat -c
adb shell am start -W -n "$PKG/.MainActivity"
ok=""
for i in $(seq 1 12); do
  sleep 5
  adb shell uiautomator dump /sdcard/ui.xml >/dev/null 2>&1 && adb pull /sdcard/ui.xml ui.xml >/dev/null 2>&1 || continue
  if grep -q "su questo telefono" ui.xml; then ok=1; break; fi
done
adb shell screencap -p /sdcard/screen.png && adb pull /sdcard/screen.png smoke-screen.png
if [ -z "$ok" ]; then
  echo "::error::La pagina dell'app non risulta caricata"
  [ -f ui.xml ] && head -c 4000 ui.xml
  adb logcat -d | grep -iE "chromium|capacitor|webview|AndroidRuntime" | tail -150
  exit 1
fi
echo "App avviata: la pagina è caricata e salva i dati solo sul telefono."
