# App Updates

> Scope: how a running app learns that a newer version exists and offers it — the Android
> in-app update prompt (Google Play, flexible flow). The PWA's own reload prompt is
> [[Web]] "Offline and updates"; this page links to it rather than restating it.
> Related: [[Web]] · [[MobileApp]] · [[Release]] · [[Testing]] · [[I18n]]
> Updated: 2026-12-09

## Facts

### The two platforms

| | Where a new version comes from | What the app shows | Code |
|---|---|---|---|
| PWA | a deploy; the service worker installs it beside the running build | a snackbar *Reload* that stays until acted on | `lib/widgets/pwa_update_listener.dart` ([[Web]]) |
| Android | Google Play | a `MaterialBanner` *Update*, then *Restart*, each with *Close* | `lib/widgets/app_update_listener.dart`, `lib/services/app_update.dart` |

Both listeners are wrapped around every screen by `MaterialApp.builder` in `lib/main.dart`
(`PwaUpdateListener` outside, `AppUpdateListener` inside) and use the app's one
`scaffoldMessengerKey`. Each is a no-op on the other platform.

### Android — the Play In-App Updates flexible flow

The plugin is `in_app_update` ^5.0.0 (`pubspec.yaml`), which links Play Core
`com.google.android.play:app-update` 2.1.0 (the plugin's own Gradle file). Only its *flexible*
flow is used — background download, the app keeps running — never the blocking *immediate*
one.

**When it asks.** Once per launch, after the first frame (`AppUpdateListener.initState`).
`AppUpdatePrompt.pending()` (`lib/services/app_update.dart`) answers, in this order:

1. `PlayAppUpdateSource.supported` — false on the web (`kIsWeb`), off Android
   (`defaultTargetPlatform`) and in a debug build (`kDebugMode`): nothing more is read, not
   even SharedPreferences, and the plugin is never called (it has no web implementation).
2. The installer: `PackageInfo.installerStore` must be `com.android.vending` (the Play Store,
   internal testing and internal app sharing included). A sideloaded or `flutter run` APK
   stops here; Play would refuse it anyway (`ERROR_APP_NOT_OWNED`).
3. `InAppUpdate.checkForUpdate()`: `installStatus == downloaded` → **downloaded** (a download
   from an earlier run never installed); `updateAvailable` with `flexibleUpdateAllowed` →
   **available**; anything else → none. Any exception — no Play Store, signed out, offline,
   an availability code the plugin cannot map (its `firstWhere` throws) — is none: the user
   never sees an error from a prompt they did not ask for.
4. The snooze, for **available** only: SharedPreferences `appUpdateSnoozedUntil` (an ISO-8601
   UTC instant); before it, none. Play is asked even while snoozed, because a finished
   download is never snoozed (below).

**What it shows.** A `MaterialBanner` at the top of the screen, through the app's
`scaffoldMessengerKey` (`showMaterialBanner`), with two actions: *Close*
(`MaterialLocalizations.closeButtonLabel`, so no ARB key of its own) and the one below. A
banner does not time out, and it has its own queue: the app's snackbars still show while it is
up. `showMaterialBanner` asserts that a `Scaffold` is mounted, so `AppUpdateListener` first
looks for one under the messenger and, until there is one, re-tries after each frame
(`_hasScaffold`); every screen of the app has one, so in practice it shows at once.

- *available* — "A new version of CountScore is available", action *Update* (ARB
  `appUpdateAvailable`, `appUpdateDownload`). *Update* calls `startFlexibleUpdate`: Play
  shows its own consent sheet, then downloads in the background. The plugin replies to that
  call when the download reaches `DOWNLOADED`, with `USER_DENIED_UPDATE`, or on an install
  error — but **not** when the user cancels the download from Play's notification. So
  `PlayAppUpdateSource.download()` also listens to the plugin's install-state stream
  (`InAppUpdate.installUpdateListener`): `downloaded` ends the wait with success, `canceled`
  and `failed` without.
- *downloaded* — "The new version of CountScore is downloaded", action *Restart*
  (`appUpdateDownloaded`, `appUpdateRestart`), shown when the download completes in this run
  or found at launch. *Restart* calls `completeFlexibleUpdate` (Play's `completeUpdate`): Play
  installs and restarts the app. Play does **not** install a flexible download by itself:
  until `completeUpdate` is called it waits on the device, which is why *Restart* is offered
  at every start. The plugin replies to `completeFlexibleUpdate` only on an error (no earlier
  check, no foreground activity) — on success the app is replaced — so the call is started,
  never awaited, and an error is ignored.

**Snooze.** *Close* on the *Update* banner, or a download that ends without completing
(declined in Play's sheet, cancelled, failed), writes `appUpdateSnoozedUntil` = now (in UTC) +
`AppUpdatePrompt.snoozePeriod` (**3 days**). Closing *Restart* hides it for this run only, as
Google recommends prompting for a downloaded update until it is installed. Acting on a
banner's other action does not snooze.

### Data and permissions

The app sends nothing for this: the plugin talks to the Play Store app on the device, and
Play contacts Google under the Google Play Terms of Service. Google's data-safety table for
in-app updates (developer.android.com/guide/playcore/in-app-updates, "Data safety", read
2026-12-09): device metadata, application version, installed modules and asset packs,
collected "to determine if an update is available", encrypted, not transferred to third
parties, deleted after a fixed retention period. That is Play's processing, as for the
in-app review sheet (`in_app_review`, [[MobileApp]]), which the declaration has never listed;
`PLAY_STORE_DATA_SAFETY.md` "Do NOT declare" records the reasoning, and that it is a judgment
call Google leaves to the developer. The plugin's
`AndroidManifest.xml` declares no permission and `app-update` 2.1.0 adds none to the merged
release manifest ([[Release]] "Permissions").

`THIRD_PARTY_LICENSES.md` carries the plugin (MIT) and a note that `app-update` is a Google
binary under the Play Core Software Development Kit Terms of Service, resolved by Gradle at
build time (`scripts/third_party_licenses.py`, `NOTES`).

### Tests

`test/services/app_update_test.dart` runs the real plugin Dart code over a mocked
`de.ffuf.in_app_update/methods` channel and `de.ffuf.in_app_update/stateEvents` stream; `test/widgets/app_update_listener_test.dart` drives
the listener with a fake `AppUpdateSource` and a hand-moved clock ([[Testing]]). The full
flow — Play's sheet, the download, the restart — needs a Play-installed build on a device
and an older version installed; it is a `release-android` internal-testing pass
(`flutter-device-test`), not automated.

## Decisions & History

- **Flexible only, dismissible, snoozed for three days (user, 2026-12-09).** No forced
  update, so Play's immediate flow is never called. "A few days" became
  `Duration(days: 3)`. `wip/todo/2026-12-09-android-does-not-offer-the-latest-version.md`
  (open until the device pass from Play internal testing).
- **A downloaded update is never snoozed (review of #305, 2026-12-09).** The first version
  snoozed a closed *Restart* too, believing Play installed a waiting download by itself; it
  does not, so a closed *Restart* would have left the download on the device for three days
  at a time. Since then Play is asked at every start, snoozed or not, and only an
  *available* update is put off — by a dismissal, or by a download declined or cancelled.
- **`in_app_update`, not `in_app_update_flutter` or `in_app_update_android` (2026-12-09).**
  `in_app_update` 5.0.0 (2026-07, MIT, jonasbark.de, 160/160 pub points, about 527 000
  downloads in 30 days) is Android-only, a thin method channel over the current Play Core
  `app-update` 2.1.0, and exposes exactly the flexible calls. `in_app_update_flutter` 4.1.3
  (2026-11, 160 points, about 18 000 downloads) adds an iOS StoreKit side CountScore does not
  ship and a "force update" model it does not want; `in_app_update_android` 1.1.7 (2026-09, 92
  downloads, 2 likes) has too little use to trust with the update path.
- **The installer check before Play (2026-12-09).** Play answers a non-Play install with an
  error that the catch already turns into silence; reading `installerStore` first makes the
  entry's "no-op on a non-Play install" a decision the code states and a test pins, and saves
  a Play round trip on sideloaded builds.
- **A snackbar, not a `MaterialBanner` (2026-12-09).** The entry asked for the PWA's visual
  "if it fits"; it does, with `showCloseIcon` added for the dismissal the entry requires.
  > **Reversed by the user (2026-12-09)** — a `MaterialBanner` instead, because a persistent
  > snackbar queues every other snackbar of the app behind it, on every launch the prompt
  > shows. Same actions and snooze rules; *Close* replaces the close icon and the swipe.
- **No conditional import (2026-12-09).** Unlike `pwa_update.dart`, the plugin's Dart side is
  a plain method channel that compiles on the web; `supported` keeps it from being called
  there. `scripts/build_web.sh` and `scripts/check_web_build.sh` passed with it in the tree.
