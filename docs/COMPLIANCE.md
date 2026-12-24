# Conformità: privacy e sicurezza

Valutazione aggiornata al 24 dicembre 2026. Non è una consulenza legale: se l'app viene venduta, monetizzata o usata da professionisti con i dati dei clienti, conviene farla rivedere da un esperto.

## Come funziona l'app (rilevante per le norme)
- Tutti i dati restano sul dispositivo dell'utente (`localStorage` del browser o della WebView Android). Nessun server, account, analytics, pubblicità o SDK di terze parti.
- Gli sviluppatori non ricevono né possono vedere alcun dato.
- Dati trattati: movimenti (importi, descrizioni, categorie, date, stipendio), ricorrenti, investimenti (piani, valori, rendimenti, composizione) e saldi del conto. Sono dati personali finanziari: **non** sono categorie particolari (art. 9 GDPR), ma sono riservati e possono rivelare indirettamente abitudini o informazioni delicate tramite le descrizioni libere.
- L'app non si collega a banche o intermediari (niente accesso ai conti, niente pagamenti) e non dà consigli di investimento: i numeri li inserisce l'utente.
- Versione web: GitHub Pages; versione opzionale come artifact di Claude (dati nell'archivio privato dell'utente su claude.ai).
- App Android: stesso codice in un guscio Capacitor, **senza alcun permesso**, nemmeno Internet.

## Norme considerate

| Norma | Si applica? | Cosa è stato fatto |
|---|---|---|
| **GDPR** (Reg. UE 2016/679) | L'uso personale rientra nell'esenzione domestica (art. 2.2.c) e lo sviluppatore non tratta i dati inseriti nell'app. È titolare solo dei messaggi ricevuti dal progetto (email, GitHub). Chi usa l'app per lavoro con dati di altri ha i propri obblighi. | Privacy by design e by default (art. 25): dati solo locali, nessun permesso Android, nessun backup cloud, nessuna risorsa esterna (font inclusi, niente Google Fonts, che riceverebbe l'IP dell'utente). Minimizzazione: dai file importati si tengono solo i campi previsti. Informativa (art. 13) in IT/EN. Diritti: accesso, rettifica, portabilità (JSON documentato da `schema.json` e CSV), cancellazione singola e totale ("Elimina tutti i dati"). Responsabilità e base giuridica indicate nell'informativa. [Procedura data breach](DATA-BREACH.md) (artt. 33-34). |
| **Data Act** (Reg. UE 2023/2854) | No: riguarda prodotti connessi e servizi correlati. | La portabilità dei dati è comunque garantita (JSON e CSV in formato aperto). |
| **Cyber Resilience Act** (Reg. UE 2024/2847) | No finché l'app è software open source non monetizzato. Diventa applicabile se viene messa sul mercato in un'attività commerciale (vendita, abbonamenti, pubblicità). | Già impostate le buone pratiche richieste: canale di segnalazione delle vulnerabilità (`SECURITY.md`), aggiornamenti di sicurezza, nessuna superficie d'attacco remota, dipendenze monitorate (Dependabot, `npm audit`), azioni CI fissate per SHA, checksum SHA-256 dell'APK. |
| **PSD2** (Dir. UE 2015/2366) e servizi di pagamento | No: l'app non accede ai conti (niente AISP) e non dispone pagamenti. | Da rivalutare se si aggiungesse il collegamento ai conti bancari. |
| **MiFID II** (Dir. UE 2014/65) / consulenza finanziaria | No: l'app mostra solo calcoli sui dati inseriti dall'utente e non dà raccomandazioni personalizzate. | Avvertenza "non è consulenza finanziaria o fiscale" nell'informativa e nell'app. |
| **NIS2** (Dir. UE 2022/2555, D.Lgs. 138/2024) | No: riguarda organizzazioni di settori essenziali/importanti. | — |
| **ePrivacy / cookie** (art. 122 Codice privacy) | Sì per la versione web, ma `localStorage` è usato solo per far funzionare l'app (strettamente necessario): nessun banner richiesto. | Nessun cookie, tracciamento o risorsa di terze parti. |
| **European Accessibility Act** (Dir. UE 2019/882, D.Lgs. 82/2022) | Non per un'app personale gratuita; riguarderebbe i servizi bancari al consumatore. | Etichette accessibili, contrasto, focus visibile e riduzione delle animazioni già presenti. |
| **Policy Google Play** | Sì se l'app viene pubblicata sul Play Store. | Nessun permesso, informativa pubblica, nessun dato raccolto o condiviso. |

## Documenti
- [Informativa privacy](../privacypolicy.html) e [termini d'uso](../terms.html), IT/EN, raggiungibili da *Privacy e dati* in fondo all'app.
- [Licenze open source](../licenses.html) dei font e dei componenti inclusi nell'APK. La build si ferma se una dipendenza npm diretta non è elencata.
- [Procedura data breach](DATA-BREACH.md).
- **Marketing**: nessuna comunicazione commerciale, quindi nessun consenso da raccogliere.
- **Accordi sul trattamento (art. 28)**: nessun fornitore tratta per conto del progetto i dati inseriti nell'app, quindi nessun accordo necessario per quelli. Le email ricevute passano da Gmail: con un uso commerciale va valutato un account Google Workspace, che prevede un accordo sul trattamento.
- **Consenso per i dati di altre persone**: a differenza di Training-Track, qui non c'è una sezione per importare dati di terzi, quindi l'app non lo chiede.

## Misure tecniche
- Content Security Policy: nessuna connessione o risorsa da domini esterni; `referrer` disattivato.
- Android: nessun permesso (anche `INTERNET` rimosso dal manifest finale, con controllo automatico in CI e su emulatore), backup cloud disattivato, `usesCleartextTraffic=false`, FileProvider limitato alla cache, debug WebView disattivato, file esportati cancellati al riavvio.
- Importazione: limite di 20 MB, validazione completa del formato, solo i campi previsti, testi troncati a 200 caratteri.
- Integrità: se i dati salvati non sono leggibili l'app avvisa e non li sovrascrive finché non si importa un backup; se un salvataggio non riesce lo segnala.
- Esportazione CSV protetta dalla *CSV injection* (le celle di testo che iniziano con `= + - @` non diventano formule); escaping HTML dei dati mostrati.
- CI con permessi minimi: solo il job di rilascio può scrivere nel repo, e solo dopo la prova su emulatore.

## Da fare se l'app viene pubblicata sul Play Store
1. Compilare la sezione *Data safety*: nessun dato raccolto né condiviso (i dati finanziari sono trattati solo sul dispositivo).
2. Compilare la dichiarazione *Financial features* indicando che l'app non offre servizi finanziari (né prestiti, pagamenti o investimenti), ma solo un registro personale.
3. Inserire l'URL pubblico dell'informativa (es. `https://<utente>.github.io/Finance-Track/privacypolicy.html`).
4. Firmare l'APK con una chiave di rilascio (segreti `ANDROID_KEYSTORE_*`): le build di debug non vanno distribuite.

## Da rivalutare se
- si aggiunge un server, sincronizzazione cloud, account o analytics (servirebbero base giuridica, DPA con i fornitori, eventualmente DPIA);
- si collegano conti bancari o broker (PSD2/open banking) o si scaricano quotazioni da servizi esterni (andrebbero aggiunti il permesso Internet e i domini alla CSP, con informativa aggiornata);
- l'app diventa a pagamento o con pubblicità (si applica il Cyber Resilience Act);
- si aggiungono suggerimenti di investimento personalizzati (possibile consulenza ai sensi MiFID).
