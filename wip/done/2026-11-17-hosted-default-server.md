# The app does nothing connected until a user hosts a server

**Status:** done (2026-12-09) — closed by feat/hosted-default-server. `BackendProvider.defaultServer` is offered to an install that stores no URL and used only once `ServerConsentScreen` is accepted (Generate, group Create or Join, Settings → *Use the public server*); `GROUP_ANALYSES_PER_WEEK` caps a group's analyses per week with a 402 the app shows as "available again on <date>" (Alembic 0008). Production must set `GROUP_ANALYSES_PER_WEEK=5`.

- **Noted:** 2026-11-17 — requested by the user; decisions taken 2026-12-09
- **Theme:** hosted-instance
- **Area:** backend
- **Blocks release:** no — promoted to `todo/` by the user (2026-12-09)

The connected features (groups, sync, AI analysis) are off until a user types a server URL in
Settings → Server (`lib/providers/backend_provider.dart`, no default; `BACKEND_URL` is a dev
seed only). Few users will run a backend, so most installs never see them. The request:
`https://countscore.vemore.fr.eu.org/` as the app's default server, which users may change.

This reverses a recorded decision — "the backend is the user's, not the developer's"
(2026-09-11, `.llmwiki/LlmProviders.md` and `.llmwiki/Security.md` Decisions & History) — and
the `CLAUDE.md` rules "never reintroduce a default" and "never commit a real deployment host".
That decision was about the author's NAS being compiled in silently; a public instance,
disclosed and accepted by the user, is a different shape.

**Decisions (user, 2026-12-09):**
- **Consent first.** The default is preset, but nothing is sent to it until the user opens a
  connected feature (groups, AI analysis) and accepts an explicit screen naming the server.
- **Existing configuration wins.** An install that already stores a server URL keeps it and is
  never moved to the default. An install that stores none gets the consent flow, like a new one.
- **The URL is in the code**, a constant in `lib/`; the `CLAUDE.md` rule becomes "the public
  default may appear; the private deployment host, `deploy.env` and secrets never".
- **The instance is the existing NAS one**, behind a Cloudflare proxy (`CF-Connecting-IP`
  already honoured, #301). Public groups share its database with the private ones.
- **Everything is offered**: groups, sync and AI analysis.
- **AI cap: 5 analyses per week per group**, on top of the existing per-device rate limits and
  the monthly per-group budget. The global ceiling is the free tier of the LLM provider in
  use: an exhausted provider already answers 503 + Retry-After (`backend/app/routes/comments.py`),
  which the app shows as `analysisErrorUnavailable`. Since the instance is shared, the weekly
  cap applies to the private groups too.

**Fix:**
- App: `BackendProvider` falls back to the public constant only after consent; a stored URL
  (even empty, meaning "turned off") is never replaced. Consent screen; Settings → Server keeps
  accepting any URL and offers "use the default server". Strings through `i18n-add-string`.
- Backend: a weekly per-group analysis counter (setting, e.g. `group_analyses_per_week`,
  unset = no cap), refused with its own status and detail; the app shows a localized "weekly
  limit reached, available again on <date>" message. Migration through the `db-migration` skill.
- Documents in the same change: `README.md` Privacy, `privacy_policy.md`,
  `PLAY_STORE_DATA_SAFETY.md`, `.llmwiki/Security.md`, `.llmwiki/LlmProviders.md`, the
  `CLAUDE.md` rule.

**Acceptance:**
- A fresh install that has not accepted the consent screen makes no network request.
- An install upgraded with a stored server URL still uses that URL, with no consent screen.
- After consent, a fresh install creates a group on the default server.
- The 6th analysis of a group in one week is refused, the app shows the weekly-limit message,
  and the next week's first analysis goes through (backend test with a fixed clock).
