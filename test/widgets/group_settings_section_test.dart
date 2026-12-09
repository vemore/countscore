// Settings → Group, pumped with asserts on. The create dialog once disposed its
// text controllers while its exit transition was still building the fields,
// which only a debug build notices (`_dependents.isEmpty`) — found on a Pixel on
// 2026-09-13, invisible in the release PWA.

import 'dart:convert';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:countscore/l10n/app_localizations.dart';
import 'package:countscore/providers/backend_provider.dart';
import 'package:countscore/providers/group_provider.dart';
import 'package:countscore/services/drift/database.dart';
import 'package:countscore/services/sync/sync_credentials.dart';
import 'package:countscore/widgets/group_settings_section.dart';

const _own = '33333333-3333-4333-8333-333333333333';
const _lost = '44444444-4444-4444-8444-444444444444';

/// A server that creates a group and has nothing to sync. [owner] is the device
/// the server says owns the group; null plays a server that predates owners.
/// [dormantOwner] plays an owner that has not been seen for the server's window —
/// the uninstalled phone — and [claimStatus] what it answers to a claim.
MockClient _server(
  List<http.BaseRequest> seen, {
  String? owner = _own,
  bool dormantOwner = false,
  int claimStatus = 200,
}) =>
    MockClient((request) async {
      seen.add(request);
      final claimed = claimStatus == 200 &&
          seen.any((r) => r.url.path == '/groups/me/owner/claim');
      final currentOwner = claimed
          ? _own
          : seen.any((r) => r.url.path == '/groups/me/owner')
              ? _lost
              : owner;
      if (request.url.path == '/groups/me/owner/claim') {
        return http.Response.bytes(utf8.encode('{}'), claimStatus);
      }
      final body = switch (request.url.path) {
        '/groups/me' when request.method == 'GET' => {
            'id': '11111111-1111-4111-8111-111111111111',
            'name': 'Famille',
            if (owner != null) 'owner_device_id': currentOwner,
          },
        '/groups/me/owner' => {
            'id': '11111111-1111-4111-8111-111111111111',
            'name': 'Famille',
            'owner_device_id': _lost,
          },
        '/groups' => {
            'group': {
              'id': '11111111-1111-4111-8111-111111111111',
              'name': jsonDecode(request.body)['name'],
              'comment_style': 'narrative',
              'comment_language': 'fr',
              'monthly_budget_cents': 100,
              'current_month_used_cents': 0,
              'share_token': '22222222-2222-4222-8222-222222222222',
            },
            'device': {
              'id': '33333333-3333-4333-8333-333333333333',
              'token': '33333333333343338333333333333333.secret',
              'label': 'd',
            },
          },
        '/groups/devices/me' => {
            'id': _own,
            'label': jsonDecode(request.body)['label'],
          },
        '/sync/pull' => {'deltas': [], 'server_seq_max': 0, 'has_more': false},
        '/groups/me/devices' => {
            'devices': [
              {
                'id': '33333333-3333-4333-8333-333333333333',
                'label': 'd',
                'joined_at': '2026-09-14T10:00:00Z',
                'last_seen_at': '2026-09-14T10:05:00Z',
                if (owner != null) 'is_owner': currentOwner == _own,
                if (owner != null) 'dormant': false,
              },
              if (!seen.any((r) => r.url.path.endsWith('/revoke')))
                {
                  'id': '44444444-4444-4444-8444-444444444444',
                  'label': 'Lost phone',
                  'joined_at': '2026-09-14T10:01:00Z',
                  'last_seen_at': '2026-09-14T10:02:00Z',
                  if (owner != null) 'is_owner': currentOwner == _lost,
                  if (owner != null) 'dormant': dormantOwner && !claimed,
                },
            ],
          },
        '/groups/me/devices/44444444-4444-4444-8444-444444444444/revoke' => {
            'id': '11111111-1111-4111-8111-111111111111',
            'name': 'Famille',
            'comment_style': 'narrative',
            'comment_language': 'fr',
            'monthly_budget_cents': 100,
            'current_month_used_cents': 0,
            'share_token': '55555555-5555-4555-8555-555555555555',
          },
        _ => <String, dynamic>{},
      };
      return http.Response.bytes(utf8.encode(jsonEncode(body)), 200);
    });

/// Pumps Settings → Group on a provider already pointed at [_server].
Future<GroupProvider> _pumpSection(
  WidgetTester tester,
  List<http.BaseRequest> seen, {
  String? owner = _own,
  bool dormantOwner = false,
  int claimStatus = 200,
  SyncCredentials? credentials,
}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  final group = GroupProvider(
    db: db,
    credentials: credentials ?? MemorySyncCredentials(),
    httpClient: _server(
      seen,
      owner: owner,
      dormantOwner: dormantOwner,
      claimStatus: claimStatus,
    ),
    enableStream: false,
    pollInterval: const Duration(hours: 1),
  );
  await tester.runAsync(() => group.updateBackend('https://countscore.example.com'));

  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => BackendProvider('https://countscore.example.com')),
      ChangeNotifierProvider.value(value: group),
    ],
    child: const MaterialApp(
      locale: Locale('en'),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: [Locale('en')],
      home: Scaffold(body: SingleChildScrollView(child: GroupSettingsSection())),
    ),
  ));
  return group;
}

/// Pumps Settings → Group on a fresh install: no server stored, the public one
/// offered behind its consent screen. The group provider starts with no server,
/// as the provider tree hands it one on a fresh install.
Future<(GroupProvider, BackendProvider)> _pumpOffered(
  WidgetTester tester,
  List<http.BaseRequest> seen,
) async {
  SharedPreferences.setMockInitialValues({});
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  final group = GroupProvider(
    db: db,
    credentials: MemorySyncCredentials(),
    httpClient: _server(seen),
    enableStream: false,
    pollInterval: const Duration(hours: 1),
  );
  await tester.runAsync(() => group.updateBackend(null));
  final backend = BackendProvider(null, offersDefault: true);

  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider.value(value: backend),
      ChangeNotifierProvider.value(value: group),
    ],
    child: const MaterialApp(
      locale: Locale('en'),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: [Locale('en')],
      home: Scaffold(body: SingleChildScrollView(child: GroupSettingsSection())),
    ),
  ));
  return (group, backend);
}

/// Lets the mock server's real futures complete, then settles the frames.
Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
  await tester.pumpAndSettle();
}

Future<void> _createGroup(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('group_create')));
  await tester.pumpAndSettle();
  await tester.enterText(find.byKey(const Key('group_nickname_field')), 'Alice');
  await tester.enterText(find.byKey(const Key('group_name_field')), 'Famille');
  await tester.pump();
  await tester.tap(find.byKey(const Key('group_dialog_ok')));
  // The exit transition runs here: this is where the disposed controllers used
  // to trip the framework.
  await _settle(tester);
}

void main() {
  testWidgets('creating a group through the dialog shows the group and its code', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);

    await _createGroup(tester);

    expect(tester.takeException(), isNull);
    expect(seen.map((r) => r.url.path), contains('/groups'));
    expect(tester.widget<Text>(find.byKey(const Key('group_name'))).data, 'Famille');
    expect(find.byKey(const Key('group_share_token')), findsOneWidget);

    // Stop the poll timer before the binding checks for pending timers.
    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a stored server is used as it is, with no consent screen', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);

    await tester.tap(find.byKey(const Key('group_create')));
    await tester.pumpAndSettle();
    // Straight to the create dialog: an upgraded install is never asked.
    expect(find.byKey(const Key('server_consent_title')), findsNothing);
    expect(find.byKey(const Key('group_name_field')), findsOneWidget);
    await tester.enterText(find.byKey(const Key('group_nickname_field')), 'Alice');
    await tester.enterText(find.byKey(const Key('group_name_field')), 'Famille');
    await tester.pump();
    await tester.tap(find.byKey(const Key('group_dialog_ok')));
    await _settle(tester);

    expect(seen, isNotEmpty);
    expect(seen.map((r) => r.url.host).toSet(), {'countscore.example.com'});

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a fresh install sends nothing until the consent screen is accepted',
      (tester) async {
    final seen = <http.BaseRequest>[];
    final (group, backend) = await _pumpOffered(tester, seen);

    // Offered the public server, Create and Join show.
    expect(find.text('Set up a server above first.'), findsNothing);
    await tester.tap(find.byKey(const Key('group_create')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('server_consent_title')), findsOneWidget);
    expect(find.textContaining('countscore.vemore.fr.eu.org'), findsOneWidget);

    await tester.tap(find.byKey(const Key('server_consent_decline')));
    await _settle(tester);

    // Declined: no dialog, no request, nothing stored, the offer kept.
    expect(find.byKey(const Key('group_name_field')), findsNothing);
    expect(seen, isEmpty);
    expect(backend.isConfigured, isFalse);
    expect(backend.offersDefault, isTrue);
    expect(group.baseUrl, isNull);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('backendUrl'), isNull);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('after consent, a fresh install creates its group on the default server',
      (tester) async {
    final seen = <http.BaseRequest>[];
    final (group, backend) = await _pumpOffered(tester, seen);

    await tester.tap(find.byKey(const Key('group_create')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('server_consent_accept')));
    await _settle(tester);
    expect(seen, isEmpty, reason: 'accepting alone sends nothing');

    await tester.enterText(find.byKey(const Key('group_nickname_field')), 'Alice');
    await tester.enterText(find.byKey(const Key('group_name_field')), 'Famille');
    await tester.pump();
    await tester.tap(find.byKey(const Key('group_dialog_ok')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    final create = seen.firstWhere((r) => r.url.path == '/groups');
    expect(create.url.host, 'countscore.vemore.fr.eu.org');
    expect(create.url.scheme, 'https');
    expect(seen.map((r) => r.url.host).toSet(), {'countscore.vemore.fr.eu.org'});
    expect(group.isJoined, isTrue);
    expect(tester.widget<Text>(find.byKey(const Key('group_name'))).data, 'Famille');
    expect(backend.usesDefault, isTrue);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString('backendUrl'), BackendProvider.defaultServer);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('removing a lost device shows the rotated invite code', (tester) async {
    const own = _own;
    const lost = _lost;
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);
    await _createGroup(tester);

    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);

    expect(find.text('Lost phone'), findsOneWidget);
    expect(find.text('This device'), findsOneWidget);
    // Leaving is the section's own button: this device offers no revoke.
    expect(find.byKey(const Key('group_device_revoke_$own')), findsNothing);

    await tester.tap(find.byKey(const Key('group_device_revoke_$lost')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('group_device_revoke_confirm')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    expect(
      seen.where((r) => r.method == 'POST').map((r) => r.url.path),
      contains('/groups/me/devices/$lost/revoke'),
    );
    expect(find.text('Lost phone'), findsNothing);
    expect(find.text('“Lost phone” was removed. The invite code has changed.'), findsOneWidget);
    expect(group.shareToken, '55555555-5555-4555-8555-555555555555');

    Navigator.of(tester.element(find.byType(GroupSettingsSection))).pop();
    await tester.pumpAndSettle();
    expect(find.text('55555555-5555-4555-8555-555555555555'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('the owner sees the rotate button and the owner mark', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);
    await _createGroup(tester);

    expect(group.memberships.single.isOwner, isTrue);
    expect(find.byKey(const Key('group_rotate_share_token')), findsOneWidget);

    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);
    expect(find.textContaining('Owner · '), findsOneWidget);
    expect(find.byKey(const Key('group_device_make_owner_$_lost')), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a member that is not the owner cannot rotate or remove', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen, owner: _lost);
    await _createGroup(tester);

    // The server said another device owns the group.
    expect(seen.map((r) => r.url.path), contains('/groups/me'));
    expect(group.memberships.single.isOwner, isFalse);
    expect(find.byKey(const Key('group_rotate_share_token')), findsNothing);

    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);
    expect(find.text('Lost phone'), findsOneWidget);
    expect(find.byKey(const Key('group_device_revoke_$_lost')), findsNothing);
    expect(find.byKey(const Key('group_device_make_owner_$_lost')), findsNothing);
    // The owner is about: there is nothing to claim either.
    expect(find.byKey(const Key('group_device_claim_$_lost')), findsNothing);
    expect(
      find.text("Only the group's owner can remove a device or change the invite code."),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('the owner hands the group over and loses the owner actions', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);
    await _createGroup(tester);

    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);
    await tester.tap(find.byKey(const Key('group_device_make_owner_$_lost')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('group_device_make_owner_confirm')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    final put = seen.lastWhere((r) => r.url.path == '/groups/me/owner') as http.Request;
    expect(put.method, 'PUT');
    expect(jsonDecode(put.body), {'device_id': _lost});
    expect(group.memberships.single.isOwner, isFalse);
    expect(find.text('“Lost phone” now owns the group.'), findsOneWidget);
    expect(find.byKey(const Key('group_device_revoke_$_lost')), findsNothing);

    Navigator.of(tester.element(find.byType(GroupSettingsSection))).pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('group_rotate_share_token')), findsNothing);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a member claims the group from an owner that has gone quiet', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen, owner: _lost, dormantOwner: true);
    await _createGroup(tester);

    expect(group.memberships.single.isOwner, isFalse);
    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);

    await tester.tap(find.byKey(const Key('group_device_claim_$_lost')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('group_device_claim_confirm')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    final claim = seen.lastWhere((r) => r.url.path == '/groups/me/owner/claim');
    expect(claim.method, 'POST');
    expect(group.memberships.single.isOwner, isTrue);
    expect(find.text('This device now owns the group.'), findsOneWidget);
    // With the role in hand, the owner actions are back on the other device.
    expect(find.byKey(const Key('group_device_revoke_$_lost')), findsOneWidget);

    Navigator.of(tester.element(find.byType(GroupSettingsSection))).pop();
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('group_rotate_share_token')), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a claim the server refuses leaves the role where it was', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(
      tester,
      seen,
      owner: _lost,
      dormantOwner: true,
      claimStatus: 409,
    );
    await _createGroup(tester);

    await tester.tap(find.byKey(const Key('group_devices')));
    await _settle(tester);
    await tester.tap(find.byKey(const Key('group_device_claim_$_lost')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('group_device_claim_confirm')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    expect(group.memberships.single.isOwner, isFalse);
    expect(
      find.text("The group's owner has been seen recently: ownership cannot be claimed."),
      findsOneWidget,
    );

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('a server that predates owners leaves every device the actions', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen, owner: null);
    await _createGroup(tester);

    expect(group.memberships.single.isOwner, isTrue);
    expect(find.byKey(const Key('group_rotate_share_token')), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('the nickname shows in Settings → Group and renames this device, trimmed',
      (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);
    await _createGroup(tester);

    expect(find.text('Your nickname: Alice'), findsOneWidget);

    await tester.tap(find.byKey(const Key('group_nickname_edit')));
    await tester.pumpAndSettle();
    // The rename dialog reuses the nickname field, filled with the current name.
    final field = find.byKey(const Key('group_nickname_field'));
    expect(tester.widget<TextField>(field).controller!.text, 'Alice');
    await tester.enterText(field, '   ');
    await tester.pump();
    expect(_okButton(tester).onPressed, isNull);

    await tester.enterText(field, '  Alice B  ');
    await tester.pump();
    await tester.tap(find.byKey(const Key('group_dialog_ok')));
    await _settle(tester);

    expect(tester.takeException(), isNull);
    final patch = seen.lastWhere((r) => r.url.path == '/groups/devices/me') as http.Request;
    expect(patch.method, 'PATCH');
    expect(jsonDecode(patch.body), {'label': 'Alice B'});
    expect(group.nickname, 'Alice B');
    expect(find.text('Your nickname: Alice B'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  testWidgets('an unchanged nickname sends no rename', (tester) async {
    final seen = <http.BaseRequest>[];
    final group = await _pumpSection(tester, seen);
    await _createGroup(tester);

    await tester.tap(find.byKey(const Key('group_nickname_edit')));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const Key('group_nickname_field')), '  Alice ');
    await tester.pump();
    await tester.tap(find.byKey(const Key('group_dialog_ok')));
    await _settle(tester);

    expect(seen.where((r) => r.url.path == '/groups/devices/me'), isEmpty);
    expect(find.text('Your nickname: Alice'), findsOneWidget);

    await tester.pumpWidget(const SizedBox());
    group.dispose();
  });

  // One nickname for every group (decision 8): once the device has one, joining
  // or creating another group does not ask again, and cannot rename the others.
  group('with a nickname held', () {
    testWidgets('join asks only for the invite code and joins under that nickname',
        (tester) async {
      final fake = await _pumpWithFake(tester, nickname: 'Alice');
      await tester.tap(find.byKey(const Key('group_join')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('group_nickname_field')), findsNothing);
      await tester.enterText(find.byKey(const Key('group_invite_field')), ' invite-2 ');
      await tester.pump();
      await tester.tap(find.byKey(const Key('group_dialog_ok')));
      await tester.pumpAndSettle();

      expect(fake.joined, [('invite-2', 'Alice')]);
    });

    testWidgets('create asks only for the group name and creates under that nickname',
        (tester) async {
      final fake = await _pumpWithFake(tester, nickname: 'Alice');
      await tester.tap(find.byKey(const Key('group_create')));
      await tester.pumpAndSettle();

      expect(find.byKey(const Key('group_nickname_field')), findsNothing);
      await tester.enterText(find.byKey(const Key('group_name_field')), 'Amis');
      await tester.pump();
      await tester.tap(find.byKey(const Key('group_dialog_ok')));
      await tester.pumpAndSettle();

      expect(fake.created, [('Amis', 'Alice')]);
    });
  });

  testWidgets('a sixth group is refused with its own message', (tester) async {
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));
    final text = groupActionErrorText(
        l10n, GroupActionException(GroupActionError.tooManyGroups));
    expect(text, contains('${GroupProvider.maxGroups}'));
  });

  testWidgets('the nickname field stops at 64 code points, as the server counts', (tester) async {
    await _pumpWithFake(tester);
    await tester.tap(find.byKey(const Key('group_join')));
    await tester.pumpAndSettle();
    final nickname = find.byKey(const Key('group_nickname_field'));
    String text() => tester.widget<TextField>(nickname).controller!.text;

    // 👩‍💻 is one grapheme but three code points: 21 of them are 63, 22 are 66.
    const coder = '\u{1F469}‍\u{1F4BB}';
    await tester.enterText(nickname, coder * 21);
    await tester.pump();
    expect(text().runes.length, 63);
    expect(find.text('63/64'), findsOneWidget);

    await tester.enterText(nickname, coder * 22);
    await tester.pump();
    expect(text(), coder * 21, reason: 'refused: over 64 code points');

    await tester.enterText(nickname, 'x' * 64);
    await tester.pump();
    expect(text(), 'x' * 64);
    await tester.enterText(nickname, 'x' * 65);
    await tester.pump();
    expect(text(), 'x' * 64);
  });

  group('the join and create dialogs ask for a nickname first', () {
    testWidgets('join: nickname above the invite code, empty, OK disabled until both are filled',
        (tester) async {
      final fake = await _pumpWithFake(tester);
      await tester.tap(find.byKey(const Key('group_join')));
      await tester.pumpAndSettle();

      final nickname = find.byKey(const Key('group_nickname_field'));
      final invite = find.byKey(const Key('group_invite_field'));
      expect(nickname, findsOneWidget);
      expect(invite, findsOneWidget);
      expect(tester.getTopLeft(nickname).dy, lessThan(tester.getTopLeft(invite).dy));
      expect(tester.widget<TextField>(nickname).controller!.text, isEmpty);
      expect(find.text('Your nickname'), findsOneWidget);
      expect(find.text('The others in the group will see it'), findsOneWidget);
      expect(_okButton(tester).onPressed, isNull);

      await tester.enterText(invite, '22222222-2222-4222-8222-222222222222');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'no nickname yet');

      await tester.enterText(nickname, '   ');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'a blank nickname is no nickname');

      await tester.enterText(nickname, '  Zoé  ');
      await tester.enterText(invite, '');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'no invite code');

      await tester.enterText(invite, ' 22222222-2222-4222-8222-222222222222 ');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNotNull);
      await tester.tap(find.byKey(const Key('group_dialog_ok')));
      await tester.pumpAndSettle();

      expect(fake.joined, [('22222222-2222-4222-8222-222222222222', 'Zoé')]);
      expect(fake.created, isEmpty);
    });

    testWidgets('create: nickname above the group name, empty, OK disabled until both are filled',
        (tester) async {
      final fake = await _pumpWithFake(tester);
      await tester.tap(find.byKey(const Key('group_create')));
      await tester.pumpAndSettle();

      final nickname = find.byKey(const Key('group_nickname_field'));
      final name = find.byKey(const Key('group_name_field'));
      expect(tester.getTopLeft(nickname).dy, lessThan(tester.getTopLeft(name).dy));
      expect(tester.widget<TextField>(nickname).controller!.text, isEmpty);
      expect(_okButton(tester).onPressed, isNull);

      await tester.enterText(name, 'Famille');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'no nickname yet');

      await tester.enterText(nickname, ' \t ');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'a blank nickname is no nickname');

      await tester.enterText(nickname, '  Alice ');
      await tester.enterText(name, '  ');
      await tester.pump();
      expect(_okButton(tester).onPressed, isNull, reason: 'a blank group name');

      await tester.enterText(name, ' Famille ');
      await tester.pump();
      await tester.tap(find.byKey(const Key('group_dialog_ok')));
      await tester.pumpAndSettle();

      expect(fake.created, [('Famille', 'Alice')]);
      expect(fake.joined, isEmpty);
    });
  });
}

FilledButton _okButton(WidgetTester tester) =>
    tester.widget<FilledButton>(find.byKey(const Key('group_dialog_ok')));

/// A [GroupProvider] that records what the dialogs hand it and touches no server.
class _FakeGroupProvider extends GroupProvider {
  _FakeGroupProvider(AppDatabase db, this._nickname)
      : super(db: db, credentials: MemorySyncCredentials(), enableStream: false);

  final String? _nickname;

  @override
  String? get nickname => _nickname;

  final created = <(String, String)>[];
  final joined = <(String, String)>[];

  @override
  Future<void> createGroup(String name, String deviceLabel) async =>
      created.add((name, deviceLabel));

  @override
  Future<void> joinGroup(String shareToken, String deviceLabel) async =>
      joined.add((shareToken, deviceLabel));
}

Future<_FakeGroupProvider> _pumpWithFake(WidgetTester tester, {String? nickname}) async {
  final db = AppDatabase.forTesting(NativeDatabase.memory());
  addTearDown(db.close);
  final fake = _FakeGroupProvider(db, nickname);
  await tester.pumpWidget(MultiProvider(
    providers: [
      ChangeNotifierProvider(create: (_) => BackendProvider('https://countscore.example.com')),
      ChangeNotifierProvider<GroupProvider>.value(value: fake),
    ],
    child: const MaterialApp(
      locale: Locale('en'),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: [Locale('en')],
      home: Scaffold(body: SingleChildScrollView(child: GroupSettingsSection())),
    ),
  ));
  return fake;
}
