# A local `flutter pub get` rewrites `pubspec.lock`, because this machine's SDK is not CI's

- **Noted:** 2026-12-09 — merging Dependabot #300 (drift 2.35.4) under ship-parallel
- **Theme:** tooling
- **Area:** app
- **Blocks release:** no — nothing wrong ships; it costs a detour on every local `pub get`

CI pins Flutter `3.47.2` (`.github/workflows/ci.yml`, `FLUTTER_VERSION`); this machine runs
`3.47.7`. Its SDK pins `test_api` differently, so every `flutter pub get` here —
`scripts/worktree_setup.sh`, `scripts/web_binaries.sh --refresh`, `flutter drive`,
`scripts/deploy_web.sh` — leaves `pubspec.lock` modified (`test_api` 0.7.14 → 0.7.12, the
transitive `listen` dropped). It had to be reverted by hand three times in one loop before
committing, and the PWA deployed for #300 was built from that locally re-resolved lock, not
the committed one (only a dev dependency differs, so the build is the same — but nothing
checks it).

**Fix:** align the two — bump `FLUTTER_VERSION` in CI to the machine's stable, or install the
CI's version locally (fvm or a pinned checkout) — and make `deploy_web.sh` refuse to build
when `pubspec.lock` differs from `HEAD` after its `pub get`, rather than publishing it.

**Acceptance:** after `scripts/worktree_setup.sh` on a fresh worktree, `git status` is clean;
`deploy_web.sh` stops with a clear message when the lock it built from is not the committed one.
