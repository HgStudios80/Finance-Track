# Finance-Track user guide

[Versione italiana → GUIDA.md](GUIDA.md) · [README (English)](README.en.md)

Finance-Track is a single-file web app (`index.html`) to track expenses, income, investments and net worth. Your data stays on your own device: there is no server and no account.

## 1. Installation

### Option A: publish it with GitHub Pages (recommended)

1. Fork this repository, or use your own copy.
2. Go to **Settings → Pages**.
3. Under *Build and deployment* choose **Deploy from a branch**, branch `main`, folder `/ (root)`, then **Save**.
4. After about a minute the app is online at `https://<your-user>.github.io/<repo-name>/`.

### Option B: any other static host

Any service that serves static files works (Cloudflare Pages, Netlify, your own server). Publish `index.html`, `privacypolicy.html`, `terms.html`, `licenses.html`, the `fonts/` folder and the icons.

### Option C: open the file

You can open `index.html` directly in a desktop browser. On a phone a stable web address (options A or B) is better: with a local file the browser may forget your data and the Home-screen icon often does not work.

### Option D: Android app

1. Open the repository's **Releases** section and download `Finance-Track.apk` from the `latest` release.
2. Open the file on your phone. If Android asks, allow installing apps from that source (on Xiaomi: *Settings → Privacy → Special permissions → Install unknown apps*).
3. The app works offline and asks for no permissions. To check the file is the published one, compare its SHA-256 with the `.sha256` file next to the APK.

If you already used the web version, export the JSON from the browser and import it into the app (browser data and app data are separate).

## 2. Home-screen icon

- **Android (Chrome):** three dots → **Add to Home screen**. On Xiaomi phones, if the icon does not appear, enable *Settings → Apps → Chrome → Other permissions → Home screen shortcuts*.
- **iPhone (Safari):** Share button → **Add to Home Screen**. The colours need Safari/iOS 17.5 or later.

## 3. Entering expenses and income

1. Type in the quick field, for example `12,50 pizza`, `pizza 12,50` or `1.800 salary`. The app splits amount and description by itself.
2. The category is suggested from the words of the description. You can always change it.
3. Choose **Expense** or **Income** with the toggle, check the date and press **Save**.
4. To fix an entry, tap it in the list. To delete it use the delete button: an **Undo** button appears right after.
5. The search box looks through all months and shows the total of the results.

> The interface is in Italian; labels such as *Spesa* (expense) and *Entrata* (income) refer to these.

### Recurring entries

Tick **Ripeti ogni mese** (repeat every month) for rent, subscriptions, salary or monthly contributions to an investment plan. The entry is added automatically every month on the chosen day (day 31 adapts to shorter months). Recurring entries are edited from their own section.

## 4. Reading the summary

- **Month:** income, expenses and balance, percentage saved, comparison with the previous month, expenses by category.
- **History:** last 12 months, averages and a table by category. Months more than 30% above the average are highlighted in red.
- Money put into investments is kept separate from real spending.

## 5. Investments

1. Open the investments section and add a plan (savings plan, ETF, pension fund…) with its current value, return % and monthly contribution.
2. The **amount paid in** is computed from the return: `paid in = value / (1 + P&L/100)`.
3. Update the value whenever you like: every update stays in the history.
4. **Holdings:** in the plan card enter one holding per line as `name; value €; P&L %; class`. The plan's value and return are computed from them.
5. If you only know a fund's benchmark, you can mark the holdings as an estimate: when you update the value, the lines are rescaled proportionally.
6. Pie charts show the distribution by holding or by category (money market, equity, bonds) for each plan and for your whole net worth.
7. The **account balance** is updated separately and, added to the investments, gives total net worth.

> All figures and classes are the ones you type. The app does not download prices or quotes.

## 6. Backup and moving to another device

Data is stored in that device's browser (`localStorage`) or in the Android app. If you clear the browser data, uninstall the app or change phone it is lost: the Android app deliberately disables automatic backup to Google Drive so your finances are not sent to a cloud. So:

1. Press **Esporta tutto (JSON)** (export everything) and keep the file somewhere safe, for example your cloud storage.
2. To restore or move your data, open the app on the new device and press **Importa JSON**. The file is validated before import; records with the same `id` are replaced, the others are added.
3. Entries and investments can also be exported as **CSV** (`;` separator, decimal comma) for Excel or Google Sheets.

Make a backup now and then, for example at the end of each month. In the Android app the export buttons open the share sheet: choose where to save the file (Drive, email, Files…).

### Deleting all data

At the bottom of the app, under **Privacy e dati**, the **Elimina tutti i dati** button deletes all entries, recurring items, investments and balances (it asks twice). The privacy policy, terms of use and open source licences are there too.

## 7. Customising

- Categories, colours and keywords are at the top of the script (`CATS`, `INCATS`).
- The data format is described in [`schema.json`](schema.json).
- To store data elsewhere (Supabase, Firebase, your own server) write an adapter with three functions: `subscribe`, `put`, `del` (see the [README](README.en.md)).

## 8. FAQ

**Who can see my data?** Nobody: it stays in your browser or in the app. The Android app does not even have permission to use the Internet. The repository contains code only.

**Does it work offline?** The Android app always does. The web version needs a connection to open the page; your data, however, lives in the browser, not on the internet.

**Can I use it on two phones?** Each device has its own data. To align them, export the JSON from one and import it into the other.

**Licence:** [MIT](LICENSE). Copy it, change it and use it as you like, keeping the copyright notice.
