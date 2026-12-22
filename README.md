# Kilo Auto Spares Ltd – Inventory and Accounts

Inventory and accounts app for Kilo Auto Spares Ltd. It runs in any web browser, and can be installed as an icon on a computer or phone.

## What it does

- **Inventory:** Purchase Orders, Receive Inventory, and Items & Services (the stock register, with search by part number, vendor and brand).
- **Purchase orders:** can be saved as a PDF, printed, or sent (on a phone, Send opens WhatsApp, email and other apps).
- **Sales:** sell and see daily sales, sell on credit, and estimates.
- **Estimates:** for customers who take parts and pay later. An estimate records the customer's name, mobile number, the parts and the prices. The parts leave stock when it is saved, and the sale and profit count when it is marked paid.
- **Company and staff:** expenses, employees, and a calendar of everything recorded.

## Files

Upload all of these together, in the same place (not inside a folder):

| File | What it is |
|---|---|
| `index.html` | The app |
| `manifest.webmanifest` | The app's name and icon, so it can be installed |
| `sw.js` | Lets it install, and open when the internet is down |
| `icon-192.png`, `icon-512.png`, `icon-maskable-512.png` | The Kilo logo |
| `apple-touch-icon.png` | The icon on iPhones and iPads |
| `favicon.ico` | The small icon in the browser tab |
| `README.md` | These instructions |

`supabase_tables.sql` is **not** uploaded to GitHub. You run it once in Supabase (SQL Editor → New query → Run).

## Upload to GitHub

1. Sign in at [github.com](https://github.com).
2. Click **+** (top right), then **New repository**.
3. Give it a name, for example `kilo-auto-spares`.
4. Choose **Public** or **Private** (see the note below), then click **Create repository**.
5. On the next page, click **uploading an existing file**.
6. Drag in all the files listed above.
7. Click **Commit changes**.

### To update it later

Open the repository, click **Add file → Upload files**, drag in the new `index.html`, and click **Commit changes**. GitHub replaces the old file.

## Open it as a website (GitHub Pages)

1. In the repository, go to **Settings → Pages**.
2. Under **Build and deployment**, set **Source** to **Deploy from a branch**.
3. Choose branch **main** and folder **/ (root)**, then click **Save**.
4. Wait 1–2 minutes and refresh. The link appears at the top of the Pages screen, like `https://your-username.github.io/kilo-auto-spares/`.

**Privacy:** a public repository, and any GitHub Pages site, can be seen by anyone with the link. Pages on a private repository needs a paid GitHub plan.

## Put the icon on your laptop

The icon only works from the GitHub Pages link, not from a file opened on your computer.

1. Open the GitHub Pages link in **Chrome** or **Microsoft Edge**.
2. On the home page, click **Install** in the yellow-edged bar at the top. If the bar isn't there, use the install icon at the right end of the address bar, or the browser menu (⋮ or …) → **Install Kilo Inventory Management**.
3. Click **Install** again to confirm.

An icon with the Kilo logo called **Kilo Inventory Management** is added to your desktop and Start menu. Double-click it to open the app in its own window. When you upload a new `index.html` to GitHub, the installed app picks it up the next time it opens with internet.

On a phone: open the link in Chrome (Android) and choose **Add to Home screen** or **Install app**. On an iPhone, open it in Safari and tap **Share → Add to Home Screen**.

## Where the records are kept

Records are saved online in Supabase (project `gkllqrmjtisruabtubst`), so every phone and computer that opens the app sees the same stock, sales and estimates, and changes show up on the others straight away.

- **No sign-in:** the app opens straight away. Anyone who has the link can see and change the records, so share the link only with staff.
- **First time it opens:** if Supabase is empty, the 2,499 parts and their opening stock load automatically. Records already kept in that browser are moved online.
- **Internet:** the app needs internet to open and save.
- **Keys:** `index.html` contains the Supabase *publishable* key. Never put the *secret* key in the app.

## Profit password

The profit figures are hidden behind a password. It is set near the line `const PROFIT_PASSWORD="123";` in `index.html`. Change `123` to your own password before uploading. This only hides the figures on screen; it is not strong security.
