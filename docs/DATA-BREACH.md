# Procedura in caso di violazione dei dati (data breach)

Aggiornata al 24 dicembre 2026. English summary at the end. Non è una consulenza legale.

Una violazione è qualsiasi evento che porta a perdita, modifica, divulgazione o accesso non autorizzato a dati personali.

## Che cosa può succedere
L'app non ha server: HgStudios80 non conserva dati degli utenti e non può avere una fuga da un proprio archivio. Restano questi casi:

| Caso | Esempio | Chi agisce |
|---|---|---|
| Falla nell'app | Un file importato riesce a leggere o modificare i dati | HgStudios80 |
| Distribuzione compromessa | Account GitHub, sito Pages, APK o chiave di firma nelle mani di altri | HgStudios80 |
| Dati personali finiti nel progetto | Un backup con movimenti e saldi allegato a una Issue pubblica | HgStudios80 (titolare) |
| Copia dentro Claude | Accesso non autorizzato all'account o all'archivio su claude.ai | L'utente, secondo le condizioni di Anthropic |
| Dispositivo o file dell'utente | Telefono perso, backup mandato alla persona sbagliata | L'utente (titolare, se usa l'app per lavoro con dati di altri) |

## Che cosa fa HgStudios80
1. **Annota subito** data e ora in cui ne è venuto a conoscenza: da qui decorrono i termini.
2. **Contiene il problema**: ritira la release, sospende Pages se serve, revoca token e segreti, rimuove gli allegati con dati personali. Se la chiave di firma è compromessa, non la usa più.
3. **Valuta** quali dati, quante persone e quale rischio per loro. I dati finanziari possono esporre a frodi, furto d'identità e truffe mirate, e le descrizioni libere possono rivelare informazioni delicate (per esempio sulla salute): entrambi alzano il rischio.
4. **Notifica al Garante entro 72 ore** se è titolare dei dati coinvolti, salvo che un rischio per le persone sia improbabile (art. 33 GDPR). Se le informazioni sono incomplete, invia intanto quelle che ha. Oltre le 72 ore spiega il ritardo. Servizio online: <https://servizi.gpdp.it/databreach/s/>.
5. **Avvisa le persone** senza ritardo se il rischio è elevato (art. 34). Non avendo i recapiti degli utenti, usa un avviso pubblico: GitHub Security Advisory, note di rilascio e README.
6. **Corregge**, pubblica la nuova versione e indica agli utenti che cosa fare.
7. **Registra** ogni violazione, anche se non notificata (art. 33, par. 5).

Se HgStudios80 non è titolare dei dati coinvolti (per esempio una falla che espone dati presenti solo sui dispositivi), pubblica comunque l'avviso del punto 5.

## Che cosa può fare l'utente
- **Prevenzione:** blocco schermo, telefono aggiornato, backup conservati in un posto sicuro (i file JSON e CSV non sono cifrati) e inviati solo su canali sicuri.
- **Se perde il telefono o un backup:** l'app non contiene credenziali bancarie, ma i dati possono aiutare chi tenta una truffa. Diffidare di chi contatta citando importi o investimenti e, se nelle descrizioni c'erano dati di conti o carte, avvisare la banca.
- **Se usa l'app per lavoro con dati di altri:** è titolare o responsabile del trattamento. Il titolare valuta il rischio, notifica al Garante entro 72 ore se necessario, avvisa le persone se il rischio è elevato e tiene il proprio registro; il responsabile informa il titolare senza ritardo.

## Registro delle violazioni
Va tenuto **in privato**, non in questo repository pubblico. Campi: data e ora della scoperta · che cosa è successo · dati e persone coinvolte · conseguenze · misure prese · notifica al Garante (sì/no, data, motivo) · comunicazione alle persone (sì/no, data).

## Da rivedere se cambia la legge
La proposta europea "Digital Omnibus" porterebbe il termine a 96 ore e limiterebbe la notifica ai rischi elevati. A dicembre 2026 non è in vigore: valgono le 72 ore.

---

## English summary
The app has no server, so HgStudios80 holds no user data. If a flaw, a compromised release or personal data posted in the project causes a breach, HgStudios80 records when it became aware, contains it, assesses the risk, notifies the Italian data protection authority within 72 hours where it is the controller and a risk is not unlikely (Art. 33 GDPR), warns people through a public GitHub Security Advisory, fixes it and records it privately. Exported files are not encrypted: keep them safe. Anyone using the app professionally with other people's data has their own GDPR obligations. To report a vulnerability see [SECURITY.md](../SECURITY.md).
