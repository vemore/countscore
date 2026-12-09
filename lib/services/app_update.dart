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
  /// false if the user declined it or it failed. Never throws.
  Future<bool> download();

  /// Installs the downloaded update; Play restarts the app onto it. Never
  /// throws.
  Future<void> completeUpdate();
}

/// The Play package name that marks an install from the Play Store — internal
/// testing and internal app sharing included.
const playStoreInstaller = 'com.android.vending';

Future<String?> _platformInstaller() async =>
    (await PackageInfo.fromPlatform()).installerStore;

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
  })  : _isWeb = isWeb ?? kIsWeb,
        _platform = platform ?? defaultTargetPlatform,
        _debug = debug ?? kDebugMode,
        _installer = installer ?? _platformInstaller;

  final bool _isWeb;
  final TargetPlatform _platform;
  final bool _debug;
  final Future<String?> Function() _installer;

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

  @override
  Future<bool> download() async {
    try {
      return await InAppUpdate.startFlexibleUpdate() == AppUpdateResult.success;
    } catch (_) {
      return false;
    }
  }

  @override
  Future<void> completeUpdate() async {
    try {
      await InAppUpdate.completeFlexibleUpdate();
    } catch (_) {
      // Play keeps the download and installs it once the app is in the
      // background; the user loses nothing.
    }
  }
}

/// Decides whether the "new version" prompt is due, and remembers a dismissal.
///
/// The prompt is the flexible flow only — never Play's blocking "immediate"
/// one — and it can be dismissed: a dismissed prompt stays away for
/// [snoozePeriod], so an update the user does not want yet is not offered at
/// every launch.
class AppUpdatePrompt {
  AppUpdatePrompt({AppUpdateSource? source, DateTime Function()? now})
      : source = source ?? PlayAppUpdateSource(),
        _now = now ?? DateTime.now;

  /// ISO-8601 instant until which a dismissed prompt stays hidden.
  static const prefsSnoozedUntil = 'appUpdateSnoozedUntil';

  /// "A few days" (wip/done/2026-12-09-android-does-not-offer-the-latest-version.md).
  static const snoozePeriod = Duration(days: 3);

  final AppUpdateSource source;
  final DateTime Function() _now;

  /// What to offer now: [AppUpdateStatus.none] while snoozed, otherwise what
  /// Play says. Never throws.
  Future<AppUpdateStatus> pending() async {
    if (!source.supported) return AppUpdateStatus.none;
    try {
      final prefs = await SharedPreferences.getInstance();
      final until = DateTime.tryParse(prefs.getString(prefsSnoozedUntil) ?? '');
      if (until != null && _now().isBefore(until)) return AppUpdateStatus.none;
    } catch (_) {
      return AppUpdateStatus.none;
    }
    return source.check();
  }

  /// The user closed the prompt: hide it for [snoozePeriod].
  Future<void> snooze() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        prefsSnoozedUntil,
        _now().add(snoozePeriod).toIso8601String(),
      );
    } catch (_) {
      // Not remembered: the prompt comes back at the next launch, no worse.
    }
  }
}
