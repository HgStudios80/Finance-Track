# Finance-Track

A personal web app to track **expenses, income, investments and net worth**, month by month. A single file (`index.html`, plus the fonts), no build step and nothing to install. Your data stays on your own device. There is also an [Android app](#android-app).

[🇮🇹 Italiano](README.md) · 🇬🇧 English · 📖 [User guide](GUIDE.md) · [Guida all'uso](GUIDA.md) · 📄 [Licence: MIT](LICENSE)

> The interface of the app is in Italian.

## Features

### Expenses and income
- **One-field quick entry**: type `12,50 pizza` (or `pizza 12,50`, or `1.800 salary`) and the app splits amount and description by itself.
- **Category suggested automatically** from the words of the description (e.g. "benzina" → Transport, "regalo" → Gifts, "iliad" → Home and bills); you can always change it.
- **Recurring entries**: tick "Ripeti ogni mese" and an entry (rent, subscriptions, salary, savings plan…) is added every month on the chosen day. Day 31 adapts to shorter months.
- **Edit and delete** entries, with an "Undo" right after deleting.
- **Search** across all entries of all months, with the total of the results.

### Monthly summary
- Income, expenses and balance, with the percentage saved and the comparison with the previous month.
- Share of income already spent.
- Expenses by category, with coloured bars.
- Money put into investments is kept apart from real spending.

### History (last 12 months)
- Income and expenses for each month, with the balance.
- Average spending, average income, total saved and best month.
- Table of expenses by category month by month, with months over 30% above average in red.

### Net worth and investments
- A card for each plan (savings plan, ETF, pension fund…) with value, return %, **amount paid in computed from the P&L** (`paid in = value / (1 + P&L/100)`), gain or loss in euros and monthly contribution.
- Update the value at any time: every update stays in the history.
- **Holdings of each plan**: one line per holding (`name; value €; P&L %; class`), with weight, value and return of each. The plan's value and return are computed from the holdings.
- **Estimated holdings**: for funds where only the benchmark is known (e.g. a pension fund) the holdings can be marked as an estimate (`est`): when you update the value the lines are rescaled proportionally.
- **Pie chart for each plan**, in the card of every investment that has holdings, with a legend and two views: by holding or by category (money market, equity, bonds).
- **Donut chart** of the whole net worth with four views: by category (money market, equity, bonds, cash), by type (global equity, emerging markets, single stocks…), by plan and by single holding. A legend with amounts and percentages sits next to it.
- Account balance and **total net worth** (account + investments), with the month-by-month trend.

### Backup and export
- **Export everything (JSON)**: one file with entries, recurring entries, investments and account balances, in the format described by [`schema.json`](schema.json).
- **Import JSON**: reload a backup into any copy of the app, inside or outside Claude. The file is validated before import; records with the same `id` are replaced, the others added; account balances are merged by date.
- Entries and investments as **CSV** (`;` separator, decimal comma), to open directly in Excel or Google Sheets.

## Android app

Besides the web version there is an **Android app** with the same code inside a [Capacitor](https://capacitorjs.com) shell. It works offline and **has no permissions at all**, not even Internet: your data stays on the phone and only leaves it when you tap Export.

- **Download:** the repository's *Releases* section, tag `latest` → `Finance-Track.apk` (with its SHA-256 checksum next to it). Allow installs from that source when Android asks. Requires Android 8 or later.
- **Export:** the export buttons open Android's share sheet (Drive, email, Files…). The temporary copy is deleted when the app restarts.
- **Changing phone:** automatic backup to Google Drive is disabled for this data; use *Esporta tutto (JSON)* and then *Importa JSON* on the new phone (or direct phone-to-phone transfer).
- **Build it yourself:** GitHub Actions builds the APK on every change, tests it on an emulator and publishes it. Locally you need Node 24, JDK 21 and the Android SDK: `npm ci && npm run sync`, then `./gradlew assembleDebug` in `android/`.
- **Signing:** to update the app without uninstalling it (and losing your data) the APK must always be signed with the same key: set the repository secrets `ANDROID_KEYSTORE_B64` (a base64 `.p12` file) and `ANDROID_KEYSTORE_PASSWORD`. Without them CI uses the debug key.

## Privacy and security

- No account, server, ads, usage analytics or third-party libraries; fonts are bundled in the repository (no Google Fonts).
- A *Content Security Policy* blocks every connection or resource from external domains.
- Android app: no permissions (checked automatically in CI), cloud backup disabled, WebView debugging disabled, exported files removed from the cache.
- Imported files: 20 MB limit, format validation and only the expected fields kept. CSV files are protected against *CSV injection*.
- *Privacy e dati* at the bottom of the app: [privacy policy](privacypolicy.html#en), [terms of use](terms.html#en), [open source licences](licenses.html) and **Delete all data**.
- GDPR, Data Act, Cyber Resilience Act and Google Play policy assessment (in Italian) in [`docs/COMPLIANCE.md`](docs/COMPLIANCE.md); [data breach procedure](docs/DATA-BREACH.md). To report a vulnerability: [`SECURITY.md`](SECURITY.md).

## Categories

**Expenses:** Spesa alimentare (groceries), Regali (gifts), Ristoranti e bar, Trasporti (transport), Casa e bollette (home and bills), Salute (health), Svago (leisure), Shopping, Istruzione (education), Investimenti (investments), Altro (other).
**Income:** Stipendio (salary), Tredicesima / bonus, Rimborsi (refunds), Altre entrate (other income).

Categories, colours and keywords are defined at the top of the script (`CATS` and `INCATS`) and are easy to change.

## Where data is stored

Storage is separate from the rest of the app: the interface talks to an interchangeable **store**, chosen at start-up.

| Store | When | Where the data goes |
|---|---|---|
| `claudeStore` | app published as a Claude artifact (claude.ai) | the user's private store: same data on computer and phone |
| `localStore` | file opened on its own (disk, GitHub Pages…) or Claude not reachable | the browser's `localStorage`: that device only |

Each store implements three functions:

```js
subscribe(kind, onDocs, onError) // onDocs(listOfDocuments, updated)
put(kind, doc)                   // create or replace a document (by id)
del(kind, id)                    // delete a document
```

`kind` is one of `items` (entries), `recs` (recurring), `plans` (investments) and `acct` (account, a single document with id `main`).
For another service (Supabase, Firebase, your own server) just write a new adapter with these three functions and pass it to `connect()`. The rest of the app does not change.

**The repository contains code only: no personal data.**

## Data format

The format is defined in [`schema.json`](schema.json) (JSON Schema 2020-12). In short:

```json
{
  "app": "Finance-Track",
  "version": 1,
  "exportedAt": "2026-12-15T19:00:00.000Z",
  "items": [
    { "id": "abc123", "type": "out", "amount": 12.5, "desc": "pizza", "cat": "Ristoranti e bar", "date": "2026-12-15", "ts": 1797350000000 }
  ],
  "recurring": [
    { "id": "rabc", "type": "out", "amount": 6.99, "desc": "Phone plan", "cat": "Casa e bollette", "day": 1, "last": "2026-12" }
  ],
  "investments": [
    { "id": "pabc", "name": "Example plan", "kind": "PAC", "monthly": 100, "fromAccount": true,
      "snaps": [{ "date": "2026-12-15", "value": 1000, "pnl": 1.5 }] }
  ],
  "account": { "snaps": [{ "date": "2026-12-15", "value": 1500 }] }
}
```

*(example values)*

Step-by-step instructions are in the [User guide](GUIDE.md).

## Technology

Plain HTML, CSS and JavaScript in a single file. Inter and Inter Tight fonts bundled in `fonts/` (SIL OFL licence, [`fonts/OFL.txt`](fonts/OFL.txt)). Android app built with Capacitor. Automatic light and dark theme.

## Licence

[MIT licence](LICENSE): you may copy, modify, publish and use the code for any purpose, including commercial, without asking permission, as long as you keep the copyright notice and the licence text in copies. The software is provided "as is", without warranty. [Third-party licences](licenses.html).
