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
  late GlobalKey<ScaffoldMessengerState> messengerKey;

  setUpAll(() async {
    l10n = await AppLocalizations.delegate.load(const Locale('en'));
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    fake = FakeAppUpdateSource();
    now = DateTime.utc(2026, 12, 9, 12);
  });

  /// One launch of the app: a fresh listener over the same fake, clock and storage.
  Widget app({Widget home = const Scaffold(body: Text('home'))}) {
    messengerKey = GlobalKey<ScaffoldMessengerState>();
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
      home: home,
    );
  }

  Future<void> launch(WidgetTester tester) async {
    await tester.pumpWidget(app());
    await tester.pumpAndSettle(); // the check runs after the first frame
  }

  Finder close() => find.descendant(
        of: find.byType(MaterialBanner),
        matching: find.text('Close'),
      );

  testWidgets('an available update is offered in a banner, with Update and Close',
      (tester) async {
    await launch(tester);

    expect(find.byType(MaterialBanner), findsOneWidget);
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
    expect(find.text(l10n.appUpdateDownload), findsOneWidget);
    expect(close(), findsOneWidget);
    expect(fake.downloads, 0);

    // A banner does not time out: an update is not missed for having looked away.
    await tester.pump(const Duration(minutes: 1));
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
  });

  testWidgets("the banner does not hold back the app's snackbars",
      (tester) async {
    await launch(tester);
    messengerKey.currentState!
        .showSnackBar(const SnackBar(content: Text('Game deleted')));
    await tester.pumpAndSettle();

    expect(find.text('Game deleted'), findsOneWidget);
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
  });

  testWidgets('with no Scaffold mounted nothing breaks, and the banner waits for one',
      (tester) async {
    await tester.pumpWidget(app(home: const Text('no scaffold yet')));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(fake.checks, 1);
    expect(find.text(l10n.appUpdateAvailable), findsNothing);

    // The first screen with a Scaffold shows it.
    final navigator = tester.state<NavigatorState>(find.byType(Navigator));
    navigator.push(MaterialPageRoute<void>(
      builder: (_) => const Scaffold(body: Text('a screen')),
    ));
    await tester.pumpAndSettle();
    expect(find.text(l10n.appUpdateAvailable), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a closed prompt is not shown again within the snooze period',
      (tester) async {
    await launch(tester);
    await tester.tap(close());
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

    // Acting on the prompt is not putting it off: nothing was snoozed.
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
    expect(find.byType(MaterialBanner), findsNothing);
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
    await tester.tap(close());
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
    // Closed as "available", then downloaded by Play anyway (e.g. from the store).
    await launch(tester);
    await tester.tap(close());
    await tester.pumpAndSettle();

    fake.status = AppUpdateStatus.downloaded;
    now = now.add(const Duration(days: 1));
    await launch(tester);
    expect(find.text(l10n.appUpdateDownloaded), findsOneWidget);
    await tester.tap(find.text(l10n.appUpdateRestart));
    await tester.pumpAndSettle();
    expect(fake.completes, 1);
  });

  testWidgets('no update available: no banner, no error', (tester) async {
    fake.status = AppUpdateStatus.none;
    await launch(tester);

    expect(fake.checks, 1);
    expect(find.byType(MaterialBanner), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets(
      'an unsupported build (web, debug, not Android) shows nothing and asks nothing',
      (tester) async {
    fake.supported = false;
    await launch(tester);

    expect(fake.checks, 0);
    expect(find.byType(MaterialBanner), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the real source in a test (debug) build shows nothing',
      (tester) async {
    final key = GlobalKey<ScaffoldMessengerState>();
    await tester.pumpWidget(MaterialApp(
      scaffoldMessengerKey: key,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          AppUpdateListener(messengerKey: key, child: child!),
      home: const Scaffold(body: Text('home')),
    ));
    await tester.pumpAndSettle();

    expect(find.byType(MaterialBanner), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
