# The privacy policy says IP addresses live in memory only; the access log now writes them to stdout

- **Noted:** 2026-12-20 — while adding the client-IP access log (`feat/access-log-client-ip`)
- **Theme:** privacy
- **Area:** docs
- **Blocks release:** yes — store policy: a published privacy statement must match what the server does

`privacy_policy.md` ("Your IP address", "Data Retention") says the IP is inspected "in server
memory only", is "not written to a database" and is discarded after the window. The API now
logs the client IP (with method, path without query, status, duration) on stdout, so it
persists in the container's log for as long as Docker keeps it. Not a database, but "memory
only" is no longer true. The change was not made in the access-log PR because it publishes a
new policy version (and regenerates `docs/privacy-policy.html`), which is the owner's call.

**Fix:** reword both passages (IP kept in the server log for rate-limit diagnosis and abuse
monitoring, on the server the user chose), bump to v2.17 with a Version History line, run
`scripts/build_privacy_page.py`, and check `README.md` Privacy and `PLAY_STORE_DATA_SAFETY.md`.
Decide the log retention (Docker `max-size`/`max-file` on the NAS) at the same time.

**Acceptance:**
- `privacy_policy.md` no longer says the IP is held in memory only, and its `Last Updated` line changed.
- `python3 scripts/build_privacy_page.py --check` passes.
- `docker-compose.prod.yml` bounds the api container's log size, or the entry records why not.
