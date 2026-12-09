// The Play side of the Android update prompt: when PlayAppUpdateSource asks Play at all,
// how it reads Play's answer, and that no failure ever reaches the user. The plugin's
// method channel is mocked, so the real `in_app_update` Dart code runs; Play itself only
// answers on a device with a Play-installed build (release-android, internal testing).

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:countscore/services/app_update.dart';

const _channel = MethodChannel('de.ffuf.in_app_update/methods');
const _events = EventChannel('de.ffuf.in_app_update/stateEvents');

/// What the plugin's Kotlin side sends back for `checkForUpdate`.
Map<String, Object?> _info({
  int availability = 2, // UPDATE_AVAILABLE
  bool flexible = true,
  int installStatus = 0, // UNKNOWN
}) =>
    {
      'updateAvailability': availability,
      'immediateAllowed': true,
      'immediateAllowedPreconditions': <int>[],
      'flexibleAllowed': flexible,
      'flexibleAllowedPreconditions': <int>[],
      'availableVersionCode': 12,
      'installStatus': installStatus,
      'packageName': 'com.vemore.countscore',
      'clientVersionStalenessDays': 1,
      'updatePriority': 0,
    };

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final calls = <String>[];
  Object? Function(MethodCall call) answer = (_) => null;
  // The install states the plugin's event channel sends (Play's int codes).
  var installStates = <int>[];
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    calls.clear();
    answer = (_) => null;
    installStates = [];
    messenger.setMockMethodCallHandler(_channel, (call) async {
      calls.add(call.method);
      return answer(call);
    });
    messenger.setMockStreamHandler(
      _events,
      MockStreamHandler.inline(onListen: (_, sink) {
        for (final state in installStates) {
          sink.success(state);
        }
      }),
    );
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(_channel, null);
    messenger.setMockStreamHandler(_events, null);
  });

  var installerReads = 0;

  /// A release build on Android, installed by [installer].
  PlayAppUpdateSource source({
    String? installer = playStoreInstaller,
    bool isWeb = false,
    TargetPlatform platform = TargetPlatform.android,
    bool debug = false,
  }) {
    installerReads = 0;
    return PlayAppUpdateSource(
      isWeb: isWeb,
      platform: platform,
      debug: debug,
      installer: () async {
        installerReads++;
        return installer;
      },
    );
  }

  group('builds that never ask Play', () {
    test('the web build is unsupported and asks nothing', () async {
      final s = source(isWeb: true);
      expect(s.supported, isFalse);
      expect(await s.check(), AppUpdateStatus.none);
      expect(installerReads, 0);
      expect(calls, isEmpty);
    });

    test('a debug build is unsupported and asks nothing', () async {
      final s = source(debug: true);
      expect(s.supported, isFalse);
      expect(await s.check(), AppUpdateStatus.none);
      expect(calls, isEmpty);
    });

    test('iOS is unsupported and asks nothing', () async {
      final s = source(platform: TargetPlatform.iOS);
      expect(s.supported, isFalse);
      expect(await s.check(), AppUpdateStatus.none);
      expect(calls, isEmpty);
    });

    for (final installer in [null, 'com.google.android.packageinstaller']) {
      test('an install not from Play ($installer) asks nothing', () async {
        final s = source(installer: installer);
        expect(s.supported, isTrue);
        expect(await s.check(), AppUpdateStatus.none);
        expect(installerReads, 1);
        expect(calls, isEmpty);
      });
    }
  });

  group("Play's answer", () {
    test('an update the flexible flow allows is available', () async {
      answer = (_) => _info();
      expect(await source().check(), AppUpdateStatus.available);
      expect(calls, ['checkForUpdate']);
    });

    test('no update available is nothing to offer', () async {
      answer = (_) => _info(availability: 1); // UPDATE_NOT_AVAILABLE
      expect(await source().check(), AppUpdateStatus.none);
    });

    test('an update only the immediate flow allows is not offered', () async {
      answer = (_) => _info(flexible: false);
      expect(await source().check(), AppUpdateStatus.none);
    });

    test('a download finished in an earlier run is downloaded', () async {
      answer = (_) => _info(availability: 1, installStatus: 11); // DOWNLOADED
      expect(await source().check(), AppUpdateStatus.downloaded);
    });

    test('a Play failure (not owned, no Play Store, offline) is silence',
        () async {
      answer = (_) => throw PlatformException(
            code: 'TASK_FAILURE',
            message: 'Install Error(-10): The app is not owned by any user',
          );
      expect(await source().check(), AppUpdateStatus.none);
    });

    test('an availability code the plugin cannot map is silence', () async {
      answer = (_) => _info(availability: 42);
      expect(await source().check(), AppUpdateStatus.none);
    });
  });

  group('the flexible flow', () {
    test('download reports true once Play has downloaded the update', () async {
      answer = (_) => null;
      expect(await source().download(), isTrue);
      expect(calls, ['startFlexibleUpdate']);
    });

    test('download reports false when the user declines in Play', () async {
      answer = (_) => throw PlatformException(code: 'USER_DENIED_UPDATE');
      expect(await source().download(), isFalse);
    });

    test('download reports false when the download fails', () async {
      answer = (_) => throw PlatformException(code: 'Error during installation');
      expect(await source().download(), isFalse);
    });

    test('a download cancelled from Play\'s notification ends the wait',
        () async {
      // startFlexibleUpdate gets no reply for a cancel: only the state stream says so.
      answer = (call) => Completer<Object?>().future;
      installStates = [1, 2, 6]; // PENDING, DOWNLOADING, CANCELED
      expect(await source().download(), isFalse);
      expect(calls, ['startFlexibleUpdate']);
    });

    test('a download that fails mid-way ends the wait', () async {
      answer = (call) => Completer<Object?>().future;
      installStates = [2, 5]; // DOWNLOADING, FAILED
      expect(await source().download(), isFalse);
    });

    test('the DOWNLOADED state ends the wait even before the method replies',
        () async {
      answer = (call) => Completer<Object?>().future;
      installStates = [2, 11]; // DOWNLOADING, DOWNLOADED
      expect(await source().download(), isTrue);
    });

    test('completeUpdate starts completeFlexibleUpdate and does not wait for it',
        () async {
      // On success Play restarts the app: the plugin never replies.
      answer = (call) => Completer<Object?>().future;
      await source().completeUpdate();
      await pumpEventQueue();
      expect(calls, ['completeFlexibleUpdate']);
    });

    test('completeUpdate swallows the error the plugin does reply', () async {
      answer = (_) => throw PlatformException(code: 'REQUIRE_CHECK_FOR_UPDATE');
      await source().completeUpdate();
      await pumpEventQueue();
      expect(calls, ['completeFlexibleUpdate']);
    });
  });

  group('AppUpdatePrompt', () {
    setUp(() => SharedPreferences.setMockInitialValues({}));

    test('an unsupported source is not asked, and nothing is read', () async {
      final prompt = AppUpdatePrompt(source: source(isWeb: true));
      expect(await prompt.pending(), AppUpdateStatus.none);
      expect(calls, isEmpty);
    });

    test('a snooze hides the prompt for exactly snoozePeriod', () async {
      answer = (_) => _info();
      var now = DateTime.utc(2026, 12, 9, 12);
      final prompt = AppUpdatePrompt(source: source(), now: () => now);

      expect(await prompt.pending(), AppUpdateStatus.available);
      await prompt.snooze();
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString(AppUpdatePrompt.prefsSnoozedUntil),
          '2026-12-12T12:00:00.000Z');
      calls.clear();

      now = now.add(AppUpdatePrompt.snoozePeriod - const Duration(minutes: 1));
      expect(await prompt.pending(), AppUpdateStatus.none);
      expect(calls, ['checkForUpdate'],
          reason: 'Play is still asked: a finished download is never snoozed');

      now = now.add(const Duration(minutes: 1));
      expect(await prompt.pending(), AppUpdateStatus.available);
    });

    test('a downloaded update is offered even while snoozed', () async {
      answer = (_) => _info(availability: 1, installStatus: 11); // DOWNLOADED
      final now = DateTime.utc(2026, 12, 9, 12);
      final prompt = AppUpdatePrompt(source: source(), now: () => now);
      await prompt.snooze();

      expect(await prompt.pending(), AppUpdateStatus.downloaded);
    });

    test('the snooze is stored in UTC when the clock is local', () async {
      answer = (_) => _info();
      var now = DateTime(2026, 12, 9, 12); // local time
      final prompt = AppUpdatePrompt(source: source(), now: () => now);
      await prompt.snooze();

      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(AppUpdatePrompt.prefsSnoozedUntil)!;
      expect(stored, endsWith('Z'));
      expect(stored, now.toUtc().add(AppUpdatePrompt.snoozePeriod).toIso8601String());

      now = now.add(const Duration(days: 2, hours: 23));
      expect(await prompt.pending(), AppUpdateStatus.none);
      now = now.add(const Duration(hours: 1, minutes: 1));
      expect(await prompt.pending(), AppUpdateStatus.available);
    });
  });
}
