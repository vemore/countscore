# The Android app never tells its user that a newer version is out

**Status:** done (2026-12-09) — closed by feat/android-in-app-update. On an Android build installed from Play, `AppUpdateListener` (`lib/widgets/app_update_listener.dart`) offers Play's flexible update in the PWA's snackbar plus a close icon — *Update*, then *Restart* (`completeUpdate`); closing it snoozes it for three days; web, debug and non-Play installs never ask Play (`lib/services/app_update.dart`, `in_app_update` 5.0.0, `.llmwiki/AppUpdates.md`). The device pass from Play internal testing is pending the next `release-android` run.

- **Noted:** 2026-12-09 — requested by the user
- **Theme:** in-app-update
- **Area:** android
- **Blocks release:** no — placed in `todo/` by the user (2026-12-09)

A user on an old build keeps it until the Play Store auto-updates it, if ever, and can miss
fixes that the sync protocol needs. The PWA already handles this: its service worker checks for
a new build each time the app comes back to the foreground (`web/flutter_bootstrap.js`,
`visibilitychange`) and the app offers a reload (`lib/services/pwa_update_web.dart`). Android
has nothing; `pubspec.yaml` has no in-app update dependency.

**Decisions (user, 2026-12-09):** both platforms are in scope, so the web side is done and this
entry covers Android only. The prompt is a **dismissible banner** (Play "flexible" flow): download in
the background, the user restarts when they choose, and a dismissed prompt does not come back
for a few days. No forced update.

**Fix:** the Google Play In-App Updates API through a maintained Flutter wrapper (pick on
pub.dev: maintenance, Play Core version, Android-only no-op elsewhere). On start, if an update
is available and the flexible flow is allowed, show a banner; once downloaded, a "restart to
update" action calls `completeUpdate`. Nothing happens on a build not installed from Play
(sideloaded APK, debug) or on the web. The same visual as the PWA reload banner if it fits.
Strings through `i18n-add-string`. No new data flow to our servers (Play only), but check
`PLAY_STORE_DATA_SAFETY.md` against the library's declared collection.

**State of the art** (searched 2026-12-09): Play's in-app updates offer *flexible* (background
download, app keeps running, `completeUpdate` restarts it) and *immediate* (blocking) flows;
the full flow works only on a real device with a Play-installed build, so tests use the API's
fake manager and a pass through Play internal testing. Sources:
https://developer.android.com/guide/playcore/in-app-updates,
https://pub.dev/packages/in_app_update_flutter, https://pub.dev/packages/in_app_update_android.

**Acceptance:**
- Unit/widget test with a faked update manager: update available → banner shown; dismissed →
  not shown again within the snooze period; downloaded → restart action calls `completeUpdate`.
- No update available, or a non-Play install, or web: no banner, no error.
- A device pass from Play internal testing, with an older build installed, shows the banner,
  downloads and restarts onto the new version (`flutter-device-test`).
