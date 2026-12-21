// Copia i file dell'app web nella cartella www/, usata da Capacitor.
import { cpSync, rmSync, mkdirSync } from "node:fs";
rmSync("www", { recursive: true, force: true });
mkdirSync("www");
for (const f of ["index.html", "privacypolicy.html", "manifest.webmanifest", "icon.svg", "icon-192.png", "icon-512.png", "apple-touch-icon.png"]) cpSync(f, "www/" + f);
cpSync("fonts", "www/fonts", { recursive: true }); // font inclusi nell'app: nessuna richiesta a Google Fonts
console.log("www/ pronta");
