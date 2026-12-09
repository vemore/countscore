# A refused group analysis rolls back the per-device rate-limit count it made

- **Noted:** 2026-12-09 — review of #304 (`feat/hosted-default-server`), finding 6
- **Theme:** backend-hardening
- **Area:** backend
- **Blocks release:** no — a refused call costs no LLM call; only the device limit is soft

`_check_rate_and_budget` (`backend/app/routes/comments.py`) increments the device's
`rate_limits` row (`check_and_increment`), then checks the monthly budget and the weekly cap
in the same transaction. On a refusal — 409 for the budget, and since #304 402 for the weekly
cap — it calls `session.rollback()`, which also undoes the rate-limit increment. A device whose
group is out of budget or past its weekly cap can therefore retry without limit, each retry
taking the group row lock and costing a few queries, and none of them counting against
`RL_PER_MINUTE` / `_HOUR` / `_DAY`. Pre-existing on the 409 path; #304 copied the pattern.

**Fix:** commit the rate-limit increment before the group checks (its own short transaction,
as the per-IP limiter is outside the transaction altogether), or refuse without a rollback
— nothing else has been written by then. A test: a device past the weekly cap makes
`RL_PER_MINUTE + 1` calls and gets 429 on the last.
