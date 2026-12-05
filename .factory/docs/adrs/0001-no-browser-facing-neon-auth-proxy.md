# 0001: No browser-facing Neon Auth proxy

- **Status:** accepted
- **Date:** 2026-12-05
- **Revisit if:** browser-side code needs to call Neon Auth directly, or sign-up is reopened to new users

## Context

The app is closed to new users. The catch-all route src/routes/api/auth/[...path]/+server.ts forwarded every /api/auth/* call to Neon Auth through `proxyAuthRequest`, and /api/auth/ was a public path in src/hooks.server.ts. Blocking only the sign-up paths would still leave /sign-in/social, /sign-in/email-otp, /sign-in/magic-link and /sign-in/anonymous, all of which can create accounts. Nothing in the app used the proxy: the sign-in form action and the sign-out endpoint call Neon Auth from the server through `auth` in src/lib/server/auth.ts.

## Decision

No: we do not expose a same-domain proxy to Neon Auth. All authentication goes through server-side calls on `auth` in src/lib/server/auth.ts.

## Consequences

No Neon Auth endpoint can be reached through the app, so no auth method can create an account behind the app's back, and there is no per-path blocklist to maintain. Any future browser-side auth flow (social sign-in, magic links, OTP) must be added as an explicit server route instead of re-enabling a catch-all proxy.
