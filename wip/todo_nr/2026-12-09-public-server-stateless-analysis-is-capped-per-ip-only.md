# On the public server, an unshared game's analysis is capped per IP only

- **Noted:** 2026-12-09 — while shipping `feat/hosted-default-server`
- **Theme:** hosted-instance
- **Area:** backend
- **Blocks release:** no — the provider's free tier is the global ceiling (503 when spent)

`GROUP_ANALYSES_PER_WEEK` caps the group endpoint (`/groups/me/games/{id}/comments`). An
unshared game's analysis goes to the stateless `/comments/game-analysis`, which has no device,
no group and no budget: only the in-memory per-IP limit (`IP_RL_PER_MINUTE` 5,
`IP_RL_PER_HOUR` 30). Now that every install that accepts the consent screen talks to the one
public instance, a single address can spend 30 analyses an hour — 720 a day — of the shared
free tier, and when the tier is spent every group's analyses fail with 503 until it resets.
Behind Cloudflare the IP is `CF-Connecting-IP` (#301), so the limit is at least per client.

**Fix (to decide):** a daily or weekly per-IP ceiling for the stateless path in its own
setting (unset = none, as for the group cap), or route every analysis on the public instance
through a group. Measure the free tier's actual use first (`docker logs countscore` 503s).
