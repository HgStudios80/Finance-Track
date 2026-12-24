# Security policy

🇬🇧 English · 🇮🇹 [Italiano](#italiano)

## Supported versions
Only the latest version (the `main` branch, the web app and the `latest` APK release) receives security fixes.

## Reporting a vulnerability
Please **do not open a public issue**. Use GitHub's private reporting instead:
**Security → Report a vulnerability** on this repository.

Include what is affected, how to reproduce it and the possible impact. You will get an acknowledgement within 7 days. Confirmed issues are fixed as soon as possible and disclosed in a GitHub Security Advisory once a fix is available, crediting the reporter if they wish. Personal data breaches follow [docs/DATA-BREACH.md](docs/DATA-BREACH.md).

## Scope and design
- The app stores data only on the user's device (browser `localStorage` / Android WebView). It has no server, account, analytics or third-party trackers. (The optional copy published as a Claude artifact stores data in the user's private Claude storage.)
- A Content Security Policy blocks connections and resources from external domains; fonts are bundled.
- The Android app requests **no permissions**, not even `INTERNET`; CI fails if the final manifest contains any unexpected permission, and an emulator test checks the installed app.
- Android cloud backup of app data is disabled; WebView debugging is disabled; exported files are written to the app cache and removed on the next launch.
- Imported files are size-limited (20 MB), validated and reduced to the known fields; CSV exports are protected against formula injection; displayed data is HTML-escaped.
- If saved data cannot be read, the app warns and does not overwrite it until a backup is imported; failed saves are reported.
- Dependencies are monitored by Dependabot and `npm audit` in CI; GitHub Actions are pinned to commit SHAs; release APKs ship with a SHA-256 checksum.

---

## Italiano

**Versioni supportate:** solo l'ultima versione (branch `main`, web app e APK `latest`).

**Segnalare una vulnerabilità:** non aprire una issue pubblica. Usa **Security → Report a vulnerability** in questo repository. Riceverai una risposta entro 7 giorni; le vulnerabilità confermate vengono corrette il prima possibile e pubblicate in un Security Advisory quando la correzione è disponibile. Per le violazioni di dati personali vale la [procedura data breach](docs/DATA-BREACH.md).

**Come è fatta:** dati solo sul dispositivo, nessun server o tracciamento, Content Security Policy, font inclusi, app Android senza alcun permesso (nemmeno Internet) e senza backup su cloud, file importati controllati, CSV protetti dalle formule, dipendenze controllate in CI.
