# TennisMate

Mobile-first tennis coaching PWA. Bold Sport theme. Works offline, installable on iPhone and Windows.

## Quick start

### Run it locally (Windows)

You need a tiny local web server because service workers won't run from `file://`. Easiest option:

```powershell
cd C:\Users\Miguel\OneDrive\Documentos\Claude\Projects\TennisMate
python -m http.server 8000
```

Open `http://localhost:8000` in Chrome or Edge.

If you don't have Python, use Node:
```powershell
npx http-server -p 8000
```

### Use it on your iPhone

1. On your PC, run the server above.
2. Find your PC's local IP: `ipconfig` → look for IPv4 Address (e.g. `192.168.1.42`).
3. On the iPhone (same Wi-Fi), open Safari and go to `http://192.168.1.42:8000`.
4. Tap the share button → **Add to Home Screen**. It now opens like a native app.

## Default login

- **Admin**: username `admin`, password `admin` (change later in code or extend the user UI)
- **Coach**: tap a coach name on the coach login screen — first one is "Miguel Yepes"

## What's inside

- `index.html` — the entire app (HTML + CSS + JS, no build step)
- `manifest.json` — PWA install metadata
- `sw.js` — service worker, caches the app for offline use
- `icon-192.png` / `icon-512.png` — app icons
- `ui-options-preview.html` — the original 4-design preview (kept for reference)

## Features

**Coach side**
- Home → Hot Shots / Adults / Squads
- Stage selector (Blue / Red / Orange / Green for Hot Shots; Intermediate / Advanced for Adults; single Squads)
- Term picker (active term highlighted)
- Activities grid (filtered to a class's assigned activities if the logged-in coach has one for that stage+term, otherwise shows all)
- Activity detail: name, description, instructions, equipment, video link

**Admin side**
- Activities CRUD with stage filter
- Classes CRUD with multi-select activity assignment
- Coaches CRUD
- Terms CRUD with active-term toggle

## Data

All data lives in the browser's `localStorage` under keys prefixed `tm_`. The first launch seeds:
- Default admin user
- 2 sample coaches (Miguel + Sample)
- 3 terms (Term 2 — 2026 set as active)
- ~135 real activity names pulled from the Hot Shots / Cardio Tennis screenshots
- 3 sample classes

To wipe and start fresh: open browser DevTools → Application → Local Storage → clear, then reload.

## Next steps

When you're ready to make it multi-coach across devices, the natural upgrade path is:
1. **AWS backend** (good for your AWS cert path): API Gateway + Lambda + DynamoDB
2. **Cognito** for proper authentication
3. **S3 + CloudFront** to host the static frontend

That swap is mostly replacing `load()`/`save()` calls with `fetch()` against your API. The app structure is built to make that easy.

## Tech notes

- Vanilla JS, no framework, no build step — fast to debug, easy to deploy
- Single-file SPA with a tiny custom router
- Tap targets are 36×36 minimum for thumb use during a class
- Safe-area insets respected for iPhone notch
- 480px max width — looks like a phone even on a desktop browser
