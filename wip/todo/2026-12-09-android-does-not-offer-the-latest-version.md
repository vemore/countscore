# The Android in-app update prompt has not been seen working through Play on a device

**Status:** partly done (2026-12-09) — the code landed in #305 (feat/android-in-app-update). On
an Android build installed from Play, `AppUpdateListener` (`lib/widgets/app_update_listener.dart`)
offers Play's flexible update in a `MaterialBanner` (the user's choice, 2026-12-09, over the
PWA's snackbar, which held back the app's other snackbars): *Update*, then *Restart*
(`completeUpdate`), each with *Close*. Closing *Update*, or declining or cancelling the download, snoozes it for
three days; a downloaded update is offered again at every start. Web, debug and non-Play
installs never ask Play (`lib/services/app_update.dart`, `in_app_update` 5.0.0,
`.llmwiki/AppUpdates.md`). The unit and widget tests cover acceptance criteria 1 and 2, and a
sideloaded profile build on the Xiaomi showed no prompt and no error. What is left is the device
pass below, which only a Play release can give.

- **Noted:** 2026-12-09 — requested by the user
- **Theme:** in-app-update
- **Area:** android
- **Blocks release:** no — placed in `todo/` by the user (2026-12-09)

Play only answers `checkForUpdate` for a build it installed, with a newer version on a track that
device can see. So the real flow (Play's consent sheet, the background download, *Restart*
installing and reopening the app) cannot be exercised by a test or a sideloaded build.

**Fix:** at the next `release-android` run, before promoting, install the previous version from
the internal-testing track on a device, publish the new one to that track, then open the
previous build and follow the prompt through (`flutter-device-test`). Also check that a closed
*Restart* comes back at the next start.

**Acceptance:**
- A device pass from Play internal testing, with an older build installed, shows the *Update*
  banner, downloads in the background, and *Restart* reopens the app on the new version.
- After the download, closing *Restart* and relaunching the app offers *Restart* again.
