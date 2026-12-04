# Replace loading bar

Merge `replace-loading-bar-replace` into `main`.

## Summary
Replace the striped .busy loading bar with a full-window overlay and spinning icon on the two generate screens; in the Enhance CV drawer use just the spinner.
1. src/app.css: remove the .busy rules, @keyframes busy and their reduced-motion block. Add .loading-overlay (position: fixed; inset: 0; z-index: 20, above the sticky header's z-index 5; semi-transparent background such as color-mix(in srgb, var(--bg, #fff) 75%, transparent) or rgb(0 0 0 / 0.4); display: grid; place-content: center; gap: 12px; text-align: center; it catches all clicks so nothing behind is clickable). Add .spinner (48px circle; border: 4px solid var(--line); border-top-color: var(--accent); border-radius: 50%; margin: 0 auto; animation: spin 0.9s linear infinite) and @keyframes spin { to { transform: rotate(360deg) } }. Under prefers-reduced-motion: reduce, slow the spinner to about 3s instead of stopping it, because the issue requires a rotating icon.
2. src/routes/+page.svelte: in the {#if busy} block replace the card containing <div class="busy"> with <div class="loading-overlay" role="status" aria-live="polite"> containing <div class="spinner" aria-hidden="true"></div>, <h2>{t("progress.title")}</h2> and the existing hint line (working · formatClock(elapsedSeconds) · charactersWritten). Script logic is unchanged.
3. src/routes/applications/[id]/+page.svelte: replace the {#if regenerating} bar and hint (around line 396-403) with the same loading-overlay markup (spinner plus the existing working · charactersWritten hint). In the Enhance drawer (around line 629) replace <div class="busy"><div></div></div> with <div class="spinner" aria-hidden="true"></div>, not an overlay, because the drawer is already a modal dialog and its Close button must stay clickable so the user can abort the request.
Not changed: generateApplication and progress logic in src/lib/api.ts, disabled states on the form fields, the settings-page backup busy flag (which has no bar), and i18n strings (existing keys are reused).

## Why
Refs replace-loading-bar: Replace loading bar

## Verification
- Acceptance: pass (run /home/smudgee/.local/state/flowline/cv-exe-2294984f/cache/run-ASjVVo, commit eef8077ee9790f7d33cf0855831501e7352e5677)
Built offline and opened the unauthenticated entry page in Chromium

## Low review notes
medium src/app.css:152 The overlay blocks pointer clicks but leaves covered controls keyboard-accessible. On both generation screens, Tab and Enter can still activate header links and navigate away while generation is running. Make the background inert while the overlay is active, keeping the progress status outside the inert subtree; leave the Enhance CV drawer unchanged.

Human review required; no auto-merge.
