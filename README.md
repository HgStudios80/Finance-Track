# Finance-Track

App web personale per tenere traccia di **spese, entrate, investimenti e patrimonio**, mese per mese. Un solo file (`index.html`, più i font), niente build e niente dipendenze da installare. I dati restano sul tuo dispositivo. C'è anche un'[app Android](#app-android).

🇮🇹 Italiano · [🇬🇧 English](README.en.md) · 📖 [Guida all'uso](GUIDA.md) · [User guide](GUIDE.md) · 📄 [Licenza MIT](LICENSE)

## Funzionalità

### Spese ed entrate
- **Inserimento rapido in un solo campo**: scrivi `12,50 pizza` (oppure `pizza 12,50` o `1.800 stipendio`) e l'app separa da sola importo e descrizione.
- **Categoria suggerita in automatico** dalle parole della descrizione (es. "benzina" → Trasporti, "regalo" → Regali, "iliad" → Casa e bollette); si può sempre cambiare a mano.
- **Movimenti ricorrenti**: spuntando "Ripeti ogni mese", un movimento (affitto, abbonamenti, stipendio, PAC…) viene inserito da solo ogni mese nel giorno indicato. Il giorno 31 si adatta ai mesi più corti.
- **Modifica ed eliminazione** di un movimento, con "Annulla" subito dopo l'eliminazione.
- **Ricerca** in tutti i movimenti di tutti i mesi, con il totale dei risultati.

### Riepilogo del mese
- Entrate, spese e saldo, con la percentuale risparmiata e il confronto con il mese precedente.
- Quota delle entrate già spesa.
- Spese divise per categoria con barre colorate.
- Separazione tra soldi messi negli investimenti e spese vere e proprie.

### Storico (ultimi 12 mesi)
- Entrate e spese per ogni mese, con il saldo.
- Spesa media, entrata media, totale risparmiato e mese migliore.
- Tabella delle spese per categoria mese per mese, con evidenziati in rosso i mesi oltre il 30% sopra la media.

### Patrimonio e investimenti
- Una scheda per ogni piano (PAC, ETF, fondo pensione…) con valore, rendimento %, **versato calcolato dal P&L** (`versato = valore / (1 + P&L/100)`), guadagno o perdita in euro e versamento mensile.
- Aggiornamento del valore in qualsiasi momento: ogni aggiornamento resta nello storico.
- **Composizione di ogni piano**: un titolo per riga (`nome; valore €; P&L %; classe`), con peso, valore e rendimento di ciascuno. Valore e rendimento del piano si calcolano dalla composizione.
- **Composizioni stimate**: per i fondi di cui si conosce solo il benchmark (es. un fondo pensione) la composizione può essere segnata come stima (`est`): aggiornando il valore le voci si riscalano in proporzione.
- **Grafico a torta per ogni piano**, nella scheda di ogni investimento con una composizione, con leggenda e due viste: per titolo o per categoria (monetario, azionario, obbligazionario).
- **Grafico a torta (ad anello)** della distribuzione del patrimonio, con quattro viste: per categoria (monetario, azionario, obbligazionario, liquidità), per tipo (azionario globale, emergenti, azioni singole…), per piano e per singolo titolo. Accanto, la legenda con importi e percentuali.
- Saldo del conto e **patrimonio totale** (conto + investimenti), con l'andamento mese per mese.

### Backup ed esportazione
- **Esporta tutto (JSON)**: un unico file con movimenti, ricorrenti, investimenti e saldi del conto, nel formato descritto da [`schema.json`](schema.json).
- **Importa JSON**: ricarica un backup in qualsiasi copia dell'app, dentro o fuori da Claude. Il file viene controllato prima dell'importazione; i dati con lo stesso `id` vengono sostituiti, gli altri aggiunti; i saldi del conto vengono uniti per data.
- Movimenti e investimenti in **CSV** (separatore `;`, decimali con la virgola), da aprire direttamente in Excel o Google Fogli.

## App Android

Oltre alla versione web c'è un'**app Android** con lo stesso codice, dentro un guscio [Capacitor](https://capacitorjs.com). Funziona anche senza connessione e **non ha nessun permesso**, nemmeno Internet: i dati restano nel telefono e possono uscire solo quando premi Esporta.

- **Scaricarla:** sezione *Releases* del repository, tag `latest` → `Finance-Track.apk` (accanto c'è il checksum SHA-256 per verificarla). Sul telefono consenti l'installazione da questa fonte quando Android lo chiede. Serve Android 8 o superiore.
- **Esportare:** i tasti di esportazione aprono la condivisione di Android (Drive, email, File…). La copia temporanea viene cancellata al riavvio dell'app.
- **Cambiare telefono:** il backup automatico su Google Drive è disattivato per questi dati; usa *Esporta tutto (JSON)* e poi *Importa JSON* sul nuovo telefono (oppure il trasferimento diretto tra telefoni).
- **Compilarla da sé:** l'APK viene costruito da GitHub Actions a ogni modifica, provato su un emulatore e pubblicato. In locale servono Node 24, JDK 21 e l'Android SDK: `npm ci && npm run sync`, poi `./gradlew assembleDebug` nella cartella `android/`.
- **Firma:** per poter aggiornare l'app senza disinstallarla (e perdere i dati) l'APK va firmato sempre con la stessa chiave: impostala nei segreti del repository `ANDROID_KEYSTORE_B64` (file `.p12` in base64) e `ANDROID_KEYSTORE_PASSWORD`. Senza, la CI usa la chiave di debug.

## Privacy e sicurezza

- Nessun account, server, pubblicità, statistiche d'uso o libreria di terze parti; i font sono inclusi nel repository (niente Google Fonts).
- Una *Content Security Policy* blocca qualsiasi connessione o risorsa da domini esterni.
- App Android: nessun permesso (controllo automatico in CI), backup su cloud disattivato, debug della WebView disattivato, file esportati cancellati dalla cache.
- File importati: limite di 20 MB, controllo del formato e solo i campi previsti. CSV protetti dalla *CSV injection*.
- *Privacy e dati* in fondo all'app: [informativa privacy](privacypolicy.html), [termini d'uso](terms.html), [licenze open source](licenses.html) e **Elimina tutti i dati**.
- Valutazione di GDPR, Data Act, Cyber Resilience Act e policy di Google Play in [`docs/COMPLIANCE.md`](docs/COMPLIANCE.md); [procedura data breach](docs/DATA-BREACH.md). Per segnalare una vulnerabilità: [`SECURITY.md`](SECURITY.md).

## Categorie

**Spese:** Spesa alimentare, Regali, Ristoranti e bar, Trasporti, Casa e bollette, Salute, Svago, Shopping, Istruzione, Investimenti, Altro.
**Entrate:** Stipendio, Tredicesima / bonus, Rimborsi, Altre entrate.

Categorie, colori e parole chiave sono definiti all'inizio dello script (`CATS` e `INCATS`) e si modificano facilmente.

## Dove vengono salvati i dati

Il salvataggio è separato dal resto dell'app: l'interfaccia parla con un **archivio** intercambiabile, scelto all'avvio.

| Archivio | Quando | Dove finiscono i dati |
|---|---|---|
| `claudeStore` | app pubblicata come artifact di Claude (claude.ai) | archivio privato dell'utente: stessi dati su computer e telefono |
| `localStore` | file aperto da solo (disco, GitHub Pages…) o Claude non raggiungibile | `localStorage` del browser: solo quel dispositivo |

Ogni archivio implementa tre funzioni:

```js
subscribe(kind, onDocs, onError) // onDocs(elencoDocumenti, aggiornato)
put(kind, doc)                   // crea o sostituisce un documento (per id)
del(kind, id)                    // elimina un documento
```

`kind` è uno tra `items` (movimenti), `recs` (ricorrenti), `plans` (investimenti) e `acct` (conto, un solo documento con id `main`).
Per un altro servizio (Supabase, Firebase, un server tuo) basta scrivere un nuovo adattatore con queste tre funzioni e passarlo a `connect()`. Il resto dell'app non cambia.

Fuori da Claude l'esportazione scarica i file normalmente; dentro Claude usa la capacità `downloads`.

**Il repository contiene solo il codice: nessun dato personale.**

## Formato dei dati

Il formato è definito in [`schema.json`](schema.json) (JSON Schema 2020-12). In breve:

```json
{
  "app": "Finance-Track",
  "version": 1,
  "exportedAt": "2026-12-15T19:00:00.000Z",
  "items": [
    { "id": "abc123", "type": "out", "amount": 12.5, "desc": "pizza", "cat": "Ristoranti e bar", "date": "2026-12-15", "ts": 1797350000000 }
  ],
  "recurring": [
    { "id": "rabc", "type": "out", "amount": 6.99, "desc": "Abbonamento telefono", "cat": "Casa e bollette", "day": 1, "last": "2026-12" }
  ],
  "investments": [
    { "id": "pabc", "name": "PAC esempio", "kind": "PAC", "monthly": 100, "fromAccount": true,
      "snaps": [{ "date": "2026-12-15", "value": 1000, "pnl": 1.5 }] }
  ],
  "account": { "snaps": [{ "date": "2026-12-15", "value": 1500 }] }
}
```

*(valori di esempio)*

Nell'archivio di Claude gli stessi documenti stanno in:

| Percorso | Contenuto |
|---|---|
| `data/users/<id>/<movimento>` | movimenti (`items`) |
| `data/users/<id>/lists/rec/<id>` | ricorrenti (`recurring`) |
| `data/users/<id>/lists/inv/<id>` | investimenti (`investments`) |
| `data/users/<id>/lists/acct/main` | conto (`account`) |

## Usarla in modo indipendente

1. Scarica `index.html` con la cartella `fonts/` (e `privacypolicy.html`, `terms.html`, `licenses.html`) e aprilo nel browser, oppure pubblicalo con **GitHub Pages** (Settings → Pages → branch `main`).
2. Se hai già dei dati in Claude: dall'app in Claude premi **Esporta tutto (JSON)**, poi nella copia indipendente premi **Importa JSON**.
3. Ricordati che in questa modalità i dati restano in quel browser: fai un backup JSON ogni tanto.

## Uso dal telefono (Android)

Apri l'app in Chrome, tocca i tre puntini → **Aggiungi a schermata Home**. Sui telefoni Xiaomi, se l'icona non compare, attiva *Impostazioni → App → Chrome → Altre autorizzazioni → Scorciatoie schermata Home*.

In alternativa installa l'[app Android](#app-android). Istruzioni passo per passo nella [Guida all'uso](GUIDA.md).

## Tecnologie

HTML, CSS e JavaScript puri, in un unico file. Font Inter e Inter Tight inclusi nella cartella `fonts/` (licenza SIL OFL, [`fonts/OFL.txt`](fonts/OFL.txt)). App Android con Capacitor. Tema chiaro e scuro automatico.

## Licenza

[Licenza MIT](LICENSE): puoi copiare, modificare, pubblicare e usare il codice per qualsiasi scopo, anche commerciale, senza chiedere permesso, a patto di mantenere la nota di copyright e il testo della licenza nelle copie. Il software è fornito "così com'è", senza garanzie. [Licenze dei componenti di terzi](licenses.html).
