# Deploying Collectra Web

The Flutter app builds for the web (`flutter build web`) into `app/build/web`.
That folder is fully self-contained — host it as static files anywhere.

## Quick deploy: Netlify Drop (easiest)

1. Run `flutter build web --release` (from `app/`)
2. Go to https://app.netlify.com/drop
3. Drag the `build/web` folder onto the page
4. You get a live URL like `https://random-name.netlify.app` in ~1 minute

## Alternative: Firebase Hosting

```bash
npm i -g firebase-tools
firebase login
firebase init hosting     # set public dir to app/build/web, single-page app: yes
firebase deploy
```

## Alternative: GitHub Pages

Push `build/web` contents to a `gh-pages` branch; enable Pages in repo settings.

## Important notes

- **sqlite3.wasm must be served with `Content-Type: application/wasm`** —
  Netlify/Firebase do this automatically for `.wasm`. A plain `python -m http.server`
  also works.
- **COOP/COEP headers (optional but recommended)** enable the faster OPFS
  storage engine; without them drift falls back to IndexedDB (slower but fine):
  ```
  Cross-Origin-Opener-Policy: same-origin
  Cross-Origin-Embedder-Policy: credentialless
  ```
  On Netlify, put these in a `_headers` file at the site root.
- **Supabase**: if `assets/.env` has real credentials, sync/auth go live with
  the site. Without it, the app runs in offline mode (local-only). The anon key
  is safe to expose on the web — security is enforced by RLS policies.
- **First load takes a few seconds**: the 1.2 MB card catalog imports into the
  browser's local database on first visit only.
- **Rebuild after data changes**: assets are baked in at build time; re-run
  `flutter build web --release` and redeploy.
