// The Android "new version" prompt (Play in-app updates, flexible flow) with a fake
// update source: what is offered, what each action does, and the snooze a dismissal
// starts. Play's own side is in test/services/app_update_test.dart.

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:countscore/l10n/app_localizations.dart';
import 'package:countscore/services/app_update.dart';
import 'package:countscore/widgets/app_update_listener.dart';

class FakeAppUpdateSource implements AppUpdateSource {
  FakeAppUpdateSource({this.status = AppUpdateStatus.available});

  AppUpdateStatus status;
  bool downloadSucceeds = true;
  @override
  bool supported = true;

  int checks = 0;
  int downloads = 0;
  int completes = 0;

  @override
  Future<AppUpdateStatus> check() async {
    checks++;
    return status;
  }

  @override
  Future<bool> download() async {
    downloads++;
    return downloadSucceeds;
  }

  @override
  Future<void> completeUpdate() async => completes++;
}

void main() {
  late AppLocalizations l10n;
  late FakeAppUpdateSource fake;
  late DateTime now;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    fake = FakeAppUpdateSource();
    now = DateTime.utc(2026, 12, 9, 12);
  });

  /// One launch of the app: a fresh listener over the same fake, clock and storage.
  Widget app() {
    final messengerKey = GlobalKey<ScaffoldMessengerState>();
    return MaterialApp(
      key: UniqueKey(),
      scaffoldMessengerKey: messengerKey,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('en', '')],
      locale: const Locale('en', ''),
      builder: (context, child) => AppUpdateListener(
        messengerKey: messengerKey,
        prompt: AppUpdatePrompt(source: fake, now: () => now),
        child: child!,
      ),
      home: const Scaffold(body: Text('home')),
    );
  }

  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle(); // the check runs after the first frame
  }

  Finder closeIcon() => find.descendant(
        of: find.byType(SnackBar),
        matching: find.byIcon(Icons.close),
      );

  testWidgets('an available update is offered, with Update and a close icon',
      (tester) async {
    await launch(tester);

    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
    expect(find.text(l10n.appUpdateDownload), findsOneWidget);
    expect(closeIcon(), findsOneWidget);
    expect(fake.downloads, 0);

    // It persists, like the PWA's: an update is not missed because a snackbar timed out.
    await tester.pump(const Duration(minutes: 1));
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
  });

  testWidgets('a dismissed prompt is not shown again within the snooze period',
      (tester) async {
    await launch(tester);
    await tester.tap(closeIcon());
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateAvailable), findsNothing);
    expect(fake.downloads, 0);

    // Next launch, two days later: nothing (Play is asked, in case a download finished).
    now = now.add(const Duration(days: 2));
    await launch(tester);
    expect(find.text(l10n.appUpdateAvailable), findsNothing);
    expect(fake.checks, 2);

    // Once the snooze is over, the update is offered again.
    now = now.add(const Duration(days: 1, minutes: 1));
    await launch(tester);
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
  });

  testWidgets('a swipe dismisses and snoozes too', (tester) async {
    await launch(tester);
    await tester.fling(
      find.text(l10n.appUpdateAvailable),
      const Offset(0, 300),
      1000,
    );
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateAvailable), findsNothing);

    now = now.add(const Duration(days: 1));
    await launch(tester);
    expect(find.text(l10n.appUpdateAvailable), findsNothing);
  });

  testWidgets(
      'Update downloads; once downloaded, Restart calls completeUpdate',
      (tester) async {
    await launch(tester);
    await tester.tap(find.text(l10n.appUpdateDownload));
    await tester.pumpAndSettle();

    expect(fake.downloads, 1);
    expect(find.text(l10n.appUpdateAvailable), findsNothing);
    expect(find.text(l10n.appUpdateDownloaded), findsOneWidget);
    expect(fake.completes, 0);

    await tester.tap(find.text(l10n.appUpdateRestart));
    await tester.pumpAndSettle();
    expect(fake.completes, 1);

    // Acting on the prompt is not dismissing it: nothing was snoozed.
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AppUpdatePrompt.prefsSnoozedUntil), isNull);
  });

  testWidgets('a download finished in an earlier run is offered as Restart',
      (tester) async {
    fake.status = AppUpdateStatus.downloaded;
    await launch(tester);

    expect(find.text(l10n.appUpdateAvailable), findsNothing);
    expect(find.text(l10n.appUpdateDownloaded), findsOneWidget);
    await tester.tap(find.text(l10n.appUpdateRestart));
    await tester.pumpAndSettle();
    expect(fake.completes, 1);
    expect(fake.downloads, 0);
  });

  testWidgets('a download declined or cancelled in Play is put off like a dismissal',
      (tester) async {
    fake.downloadSucceeds = false;
    await launch(tester);
    await tester.tap(find.text(l10n.appUpdateDownload));
    await tester.pumpAndSettle();

    expect(fake.downloads, 1);
    expect(find.byType(SnackBar), findsNothing);
    expect(fake.completes, 0);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AppUpdatePrompt.prefsSnoozedUntil), isNotNull);

    now = now.add(const Duration(days: 1));
    await launch(tester);
    expect(find.text(l10n.appUpdateAvailable), findsNothing);
  });

  testWidgets('a closed Restart prompt is not snoozed: it is back at the next start',
      (tester) async {
    fake.status = AppUpdateStatus.downloaded;
    await launch(tester);
    await tester.tap(closeIcon());
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateDownloaded), findsNothing);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(AppUpdatePrompt.prefsSnoozedUntil), isNull);

    now = now.add(const Duration(minutes: 5));
    await launch(tester);
    expect(find.text(l10n.appUpdateDownloaded), findsOneWidget);
    expect(fake.completes, 0);
  });

  testWidgets('a finished download is offered even while the update is snoozed',
      (tester) async {
    // Dismissed as "available", then downloaded by Play anyway (e.g. from the store).
    await launch(tester);
    await tester.tap(closeIcon());
    await tester.pumpAndSettle();

    fake.status = AppUpdateStatus.downloaded;
    now = now.add(const Duration(days: 1));
    await launch(tester);
    expect(find.text(l10n.appUpdateDownloaded), findsOneWidget);
    await tester.tap(find.text(l10n.appUpdateRestart));
    await tester.pumpAndSettle();
    expect(fake.completes, 1);
  });

  testWidgets('no update available: no snackbar, no error', (tester) async {
    fake.status = AppUpdateStatus.none;
    await launch(tester);

    expect(fake.checks, 1);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'an unsupported build (web, debug, not Android) shows nothing and asks nothing',
      (tester) async {
    fake.supported = false;
    await launch(tester);

    expect(fake.checks, 0);
    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the real source in a test (debug) build shows nothing',
      (tester) async {
    final messengerKey = GlobalKey<ScaffoldMessengerState>();
    await tester.pumpWidget(MaterialApp(
      scaffoldMessengerKey: messengerKey,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          AppUpdateListener(messengerKey: messengerKey, child: child!),
      home: const Scaffold(body: Text('home')),
    ));
    await tester.pumpAndSettle();

    expect(find.byType(SnackBar), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
