# Guida all'uso di Finance-Track

[English version → GUIDE.md](GUIDE.md) · [README](README.md)

Finance-Track è un'app web in un solo file (`index.html`) per tenere traccia di spese, entrate, investimenti e patrimonio. I dati restano sul tuo dispositivo: non c'è nessun server e nessun account.

## 1. Installazione

### Opzione A: pubblicarla con GitHub Pages (consigliata)

1. Fai un fork di questo repository, oppure usa il tuo.
2. Vai in **Settings → Pages**.
3. In *Build and deployment* scegli **Deploy from a branch**, branch `main`, cartella `/ (root)`, poi **Save**.
4. Dopo un minuto circa l'app è online all'indirizzo `https://<tuo-utente>.github.io/<nome-repo>/`.

### Opzione B: un altro hosting statico

Va bene qualsiasi servizio che pubblica file statici (Cloudflare Pages, Netlify, un tuo server). Pubblica `index.html`, `privacypolicy.html`, `terms.html`, `licenses.html`, la cartella `fonts/` e le icone.

### Opzione C: aprire il file

Puoi aprire `index.html` direttamente nel browser del computer. Sul telefono è meglio un indirizzo web stabile (opzioni A o B): con un file locale il browser può dimenticare i dati e l'icona sulla Home spesso non funziona.

### Opzione D: app Android

1. Apri la sezione **Releases** del repository e scarica `Finance-Track.apk` dalla versione `latest`.
2. Apri il file sul telefono. Se Android lo chiede, consenti l'installazione di app da questa fonte (sui Xiaomi: *Impostazioni → Privacy → Autorizzazioni speciali → Installa app sconosciute*).
3. L'app funziona senza connessione e non chiede permessi. Per controllare che il file sia quello pubblicato, confronta il suo SHA-256 con il file `.sha256` accanto all'APK.

Se usavi già la versione web, esporta il JSON dal browser e importalo nell'app (i dati del browser e quelli dell'app sono separati).

## 2. Icona sulla schermata Home

- **Android (Chrome):** tre puntini → **Aggiungi a schermata Home**. Sui telefoni Xiaomi, se l'icona non compare, attiva *Impostazioni → App → Chrome → Altre autorizzazioni → Scorciatoie schermata Home*.
- **iPhone (Safari):** tasto Condividi → **Aggiungi alla schermata Home**. I colori richiedono Safari/iOS 17.5 o successivo.

## 3. Inserire spese ed entrate

1. Scrivi nel campo rapido, per esempio `12,50 pizza`, `pizza 12,50` o `1.800 stipendio`. L'app separa importo e descrizione.
2. La categoria viene suggerita dalle parole della descrizione. Puoi cambiarla a mano.
3. Scegli **Spesa** o **Entrata** con l'interruttore, controlla la data e premi **Salva**.
4. Per correggere un movimento toccalo nell'elenco. Per eliminarlo usa il tasto di eliminazione: subito dopo compare **Annulla**.
5. Il campo di ricerca cerca in tutti i mesi e mostra il totale dei risultati.

### Movimenti ricorrenti

Spunta **Ripeti ogni mese** per affitto, abbonamenti, stipendio o versamenti in un PAC. Il movimento viene inserito da solo ogni mese nel giorno indicato (il giorno 31 si adatta ai mesi più corti). L'elenco dei ricorrenti si modifica dalla sezione dedicata.

## 4. Lettura del riepilogo

- **Mese:** entrate, spese e saldo, percentuale risparmiata, confronto con il mese precedente, spese per categoria.
- **Storico:** ultimi 12 mesi, medie e tabella per categoria. I mesi oltre il 30% sopra la media sono in rosso.
- Le somme versate negli investimenti sono separate dalle spese vere e proprie.

## 5. Investimenti

1. Apri la sezione investimenti e aggiungi un piano (PAC, ETF, fondo pensione…) con valore attuale, rendimento % e versamento mensile.
2. Il **versato** viene calcolato dal rendimento: `versato = valore / (1 + P&L/100)`.
3. Aggiorna il valore quando vuoi: ogni aggiornamento resta nello storico.
4. **Composizione:** nella scheda del piano inserisci un titolo per riga nel formato `nome; valore €; P&L %; classe`. Il valore e il rendimento del piano si calcolano da qui.
5. Se conosci solo il benchmark di un fondo, puoi segnare la composizione come stima: aggiornando il valore le voci si riscalano in proporzione.
6. I grafici a torta mostrano la distribuzione per titolo o per categoria (monetario, azionario, obbligazionario), per ogni piano e per tutto il patrimonio.
7. Il **saldo del conto** si aggiorna a parte e, sommato agli investimenti, dà il patrimonio totale.

> Le classi e i dati sono quelli che inserisci tu. L'app non scarica prezzi né quotazioni.

## 6. Backup e passaggio ad altri dispositivi

I dati sono salvati nel browser di quel dispositivo (`localStorage`), oppure nell'app Android. Se cancelli i dati del browser, disinstalli l'app o cambi telefono, vanno persi: nell'app Android il backup automatico su Google Drive è disattivato apposta, per non mandare i tuoi conti su un cloud. Per questo:

1. Premi **Esporta tutto (JSON)** e salva il file in un posto sicuro (per esempio il tuo cloud).
2. Per ripristinare o spostare i dati, apri l'app sul nuovo dispositivo e premi **Importa JSON**. Il file viene controllato prima di importarlo; i dati con lo stesso `id` vengono sostituiti, gli altri aggiunti.
3. Movimenti e investimenti si esportano anche in **CSV** (separatore `;`, decimali con la virgola) per Excel o Fogli Google.

Fai un backup ogni tanto, per esempio a fine mese. Nell'app Android i tasti di esportazione aprono la condivisione: scegli dove salvare il file (Drive, email, File…).

### Eliminare tutti i dati

In fondo all'app, in **Privacy e dati**, il tasto **Elimina tutti i dati** cancella movimenti, ricorrenti, investimenti e saldi (chiede conferma due volte). Lì trovi anche l'informativa privacy, i termini d'uso e le licenze open source.

## 7. Personalizzare

- Categorie, colori e parole chiave sono all'inizio dello script (`CATS`, `INCATS`).
- Il formato dei dati è descritto in [`schema.json`](schema.json).
- Per salvare altrove (Supabase, Firebase, un tuo server) si scrive un adattatore con tre funzioni: `subscribe`, `put`, `del` (vedi il [README](README.md)).

## 8. Domande frequenti

**Chi vede i miei dati?** Nessuno: restano nel tuo browser o nell'app. L'app Android non ha nemmeno il permesso di usare Internet. Il repository contiene solo il codice.

**Funziona offline?** L'app Android sì, sempre. La versione web serve una connessione per aprire la pagina; i dati però sono nel browser, non su internet.

**Posso usarla in due telefoni?** Ogni dispositivo ha i suoi dati. Per allinearli esporta il JSON da uno e importalo nell'altro.

**Licenza:** [MIT](LICENSE). Puoi copiarla, modificarla e usarla come vuoi, mantenendo la nota di copyright.
