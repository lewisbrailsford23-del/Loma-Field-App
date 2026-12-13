# Loma Field Assistant — how to put it on your iPhone (offline)

This folder is the whole app. Everything runs offline once installed. Your saved
faults live **only on your phone** (in the browser), never in these files or the repo.

## Files
- `index.html` — the app
- `manifest.webmanifest` — makes it installable as an app
- `sw.js` — the service worker that caches the app for offline use
- `icon-192.png`, `icon-512.png`, `icon-180.png` — app icons

## Put it on GitHub Pages (free, permanent, reliable offline)

1. **Create a repo:** github.com → **New repository** → name it `loma-field` →
   **Public** → **Create repository**.
   - *Public* just means someone with the exact URL could view the app page. There
     are no secrets in it, and your saved faults are never uploaded. (A private repo
     with Pages needs a paid GitHub plan.)
2. **Upload the files:** on the new repo page click **uploading an existing file**,
   then drag in **all six files above** from this folder → **Commit changes**.
3. **Turn on Pages:** repo **Settings** → **Pages** → Source **Deploy from a branch**
   → Branch **main**, folder **/ (root)** → **Save**.
4. Wait ~1 minute, refresh the Pages settings page — it shows your link:
   `https://<your-username>.github.io/loma-field/`

## Install on the iPhone
1. Open that link in **Safari** on your iPhone.
2. Tap **Share** → **Add to Home Screen** → **Add**.
3. A **Loma Field** icon appears. Open it once while you have signal (this lets it
   cache itself).

## Test it really works offline
- Open the app once online, then turn on **Airplane Mode** and open it again from the
  home-screen icon. It should load and work fully. Add a fault — it saves on the phone.

## Updating later
- To push a new version, re-upload the changed files to the repo (or I can do it once
  `gh`/GitHub is connected). The installed app refreshes itself next time it has signal.
