// Copia i file dell'app web nella cartella www/, usata da Capacitor.
import { cpSync, rmSync, mkdirSync, readFileSync } from "node:fs";
// Ogni dipendenza inclusa nell'APK deve comparire in licenses.html (obbligo delle licenze open source).
const lic = readFileSync("licenses.html", "utf8");
const missing = Object.keys(JSON.parse(readFileSync("package.json", "utf8")).dependencies).filter(d => !lic.includes(`<b>${d}</b>`));
if (missing.length) { console.error("Mancano in licenses.html: " + missing.join(", ")); process.exit(1); }
rmSync("www", { recursive: true, force: true });
mkdirSync("www");
for (const f of ["index.html", "privacypolicy.html", "terms.html", "licenses.html", "manifest.webmanifest", "icon.svg", "icon-192.png", "icon-512.png", "apple-touch-icon.png"]) cpSync(f, "www/" + f);
cpSync("fonts", "www/fonts", { recursive: true }); // font inclusi nell'app: nessuna richiesta a Google Fonts
console.log("www/ pronta");
