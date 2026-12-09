import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// What Google Play has for this install, as far as the prompt is concerned.
enum AppUpdateStatus {
  /// Nothing to offer: up to date, not a Play install, not Android, or Play
  /// could not be asked.
  none,

  /// A newer version exists and Play allows the flexible (background) flow.
  available,

  /// A flexible download has finished and waits for [AppUpdateSource.completeUpdate].
  downloaded,
}

/// The slice of the Play In-App Updates API the prompt needs, so that the
/// prompt can be tested with a fake and no platform channel.
abstract class AppUpdateSource {
  /// Whether this build can ever ask Play — checked before anything else is
  /// read, so the web, iOS and debug builds touch neither Play nor storage.
  bool get supported;

  /// Asks Play once. Never throws: any failure is [AppUpdateStatus.none].
  Future<AppUpdateStatus> check();

  /// Starts the flexible flow: Play shows its own consent sheet, then downloads
  /// in the background. Completes with true once the download is finished,
  /// false if the user declined it, cancelled it or it failed. Never throws.
  Future<bool> download();

  /// Asks Play to install the downloaded update; Play then restarts the app
  /// onto it. Returns at once and never throws: on success the app is
  /// replaced, so there is nothing to wait for.
  Future<void> completeUpdate();
}

/// The Play package name that marks an install from the Play Store — internal
/// testing and internal app sharing included.
const playStoreInstaller = 'com.android.vending';

Future<String?> _platformInstaller() async =>
    (await PackageInfo.fromPlatform()).installerStore;

Stream<InstallStatus> _platformInstallStatus() =>
    InAppUpdate.installUpdateListener;

/// The real source, over `in_app_update` (Play Core `app-update`).
///
/// It is a no-op wherever Play cannot answer: on the web (the plugin has no web
/// implementation, so it is never called there), off Android, in a debug build,
/// and on an install that did not come from the Play Store (a sideloaded or
/// `flutter run` APK) — which Play would refuse with `ERROR_APP_NOT_OWNED`.
class PlayAppUpdateSource implements AppUpdateSource {
  /// Every parameter defaults to the running build; tests pass their own.
  PlayAppUpdateSource({
    bool? isWeb,
    TargetPlatform? platform,
    bool? debug,
    Future<String?> Function()? installer,
    Stream<InstallStatus> Function()? installStatus,
  })  : _isWeb = isWeb ?? kIsWeb,
        _platform = platform ?? defaultTargetPlatform,
        _debug = debug ?? kDebugMode,
        _installer = installer ?? _platformInstaller,
        _installStatus = installStatus ?? _platformInstallStatus;

  final bool _isWeb;
  final TargetPlatform _platform;
  final bool _debug;
  final Future<String?> Function() _installer;
  final Stream<InstallStatus> Function() _installStatus;

  @override
  bool get supported =>
      !_isWeb && _platform == TargetPlatform.android && !_debug;

  @override
  Future<AppUpdateStatus> check() async {
    if (!supported) return AppUpdateStatus.none;
    try {
      if (await _installer() != playStoreInstaller) return AppUpdateStatus.none;
      final info = await InAppUpdate.checkForUpdate();
      // A download finished in an earlier run that was never installed.
      if (info.installStatus == InstallStatus.downloaded) {
        return AppUpdateStatus.downloaded;
      }
      if (info.updateAvailability == UpdateAvailability.updateAvailable &&
          info.flexibleUpdateAllowed) {
        return AppUpdateStatus.available;
      }
      return AppUpdateStatus.none;
    } catch (_) {
      // Play Store missing or signed out, no network, an availability code the
      // plugin cannot map: nobody asked for this prompt, so say nothing.
      return AppUpdateStatus.none;
    }
  }

  /// `startFlexibleUpdate` replies only when the download reaches `DOWNLOADED`,
  /// when the consent sheet is declined, or on an install error. A download the
  /// user cancels from Play's notification gets no reply at all, so the install
  /// state stream is watched as well: `canceled` or `failed` ends the wait too.
  @override
  Future<bool> download() async {
    final done = Completer<bool>();
    void finish(bool downloaded) {
      if (!done.isCompleted) done.complete(downloaded);
    }

    StreamSubscription<InstallStatus>? states;
    try {
      states = _installStatus().listen(
        (status) {
          if (status == InstallStatus.downloaded) finish(true);
          if (status == InstallStatus.canceled ||
              status == InstallStatus.failed) {
            finish(false);
          }
        },
        onError: (Object _) {},
      );
    } catch (_) {
      // Without the stream, the method's own reply still ends most downloads.
    }
    unawaited(InAppUpdate.startFlexibleUpdate().then(
      (result) => finish(result == AppUpdateResult.success),
      onError: (Object _) => finish(false),
    ));
    final downloaded = await done.future;
    await states?.cancel();
    return downloaded;
  }

  /// The plugin's `completeFlexibleUpdate` replies only on an error (no
  /// earlier `checkForUpdate`, no foreground activity); on success Play
  /// restarts the app and the call never returns. So it is started, not
  /// awaited. Until it is called the download only waits on the device, which
  /// is why the *Restart* prompt is offered again at every start.
  @override
  Future<void> completeUpdate() async {
    unawaited(InAppUpdate.completeFlexibleUpdate().then(
      (_) {},
      onError: (Object _) {},
    ));
  }
}

/// Decides whether the "new version" prompt is due, and remembers a dismissal.
///
/// The prompt is the flexible flow only — never Play's blocking "immediate"
/// one. An *available* update can be put off: dismissed, or declined in Play's
/// sheet, it stays away for [snoozePeriod]. A *downloaded* one is never
/// snoozed: it waits on the device until `completeUpdate`, so *Restart* is
/// offered at every start, as Google recommends.
class AppUpdatePrompt {
  AppUpdatePrompt({AppUpdateSource? source, DateTime Function()? now})
      : source = source ?? PlayAppUpdateSource(),
        _now = now ?? DateTime.now;

  /// ISO-8601 UTC instant until which an available update is not offered.
  static const prefsSnoozedUntil = 'appUpdateSnoozedUntil';

  /// "A few days" (wip/todo/2026-12-09-android-does-not-offer-the-latest-version.md).
  static const snoozePeriod = Duration(days: 3);

  final AppUpdateSource source;
  final DateTime Function() _now;

  /// What to offer now. Never throws.
  ///
  /// Play is asked first, even while snoozed, because a finished download must
  /// be offered regardless; the snooze then hides only an *available* update.
  Future<AppUpdateStatus> pending() async {
    if (!source.supported) return AppUpdateStatus.none;
    final status = await source.check();
    if (status != AppUpdateStatus.available) return status;
    try {
      final prefs = await SharedPreferences.getInstance();
      final until = DateTime.tryParse(prefs.getString(prefsSnoozedUntil) ?? '');
      if (until != null && _now().isBefore(until)) return AppUpdateStatus.none;
    } catch (_) {
      return AppUpdateStatus.none;
    }
    return status;
  }

  /// The user put the update off: hide an available update for [snoozePeriod].
  Future<void> snooze() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        prefsSnoozedUntil,
        _now().toUtc().add(snoozePeriod).toIso8601String(),
      );
    } catch (_) {
      // Not remembered: the prompt comes back at the next launch, no worse.
    }
  }
}
