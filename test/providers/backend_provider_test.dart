// The backend URL is a user setting. An install that has never stored one is
// offered the public default server but stays entirely offline until a consent
// screen is accepted; a stored URL, even empty, is never replaced. These tests pin the validation
// rules that decide what may be stored, and the persistence round-trip.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:countscore/providers/backend_provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BackendProvider.check', () {
    test('accepts https and strips a trailing slash', () {
      expect(BackendProvider.normalize('https://countscore.example.com/'),
          'https://countscore.example.com');
      expect(BackendProvider.normalize('  https://countscore.example.com  '),
          'https://countscore.example.com');
    });

    test('keeps an explicit port and a base path', () {
      expect(BackendProvider.normalize('https://example.com:8443/countscore/'),
          'https://example.com:8443/countscore');
    });

    test('accepts http on a private or loopback address', () {
      for (final url in const [
        'http://192.168.1.50:8000',
        'http://10.0.0.4',
        'http://172.16.3.9',
        'http://127.0.0.1:8000',
        'http://localhost:8000',
        'http://nas.local',
        'http://countscore.lan',
      ]) {
        expect(BackendProvider.normalize(url), isNotNull, reason: url);
      }
    });

    test('refuses http on a public host', () {
      final check = BackendProvider.check('http://example.com');
      expect(check.url, isNull);
      expect(check.error, BackendUrlError.insecure);
      // 172.32 is outside 172.16/12 — the off-by-one that makes the range easy
      // to get wrong.
      expect(BackendProvider.check('http://172.32.0.1').error,
          BackendUrlError.insecure);
    });

    test('refuses anything that is not an absolute http(s) URL', () {
      for (final raw in const [
        'not a url',
        'countscore.example.com',
        'ftp://example.com',
        'ws://example.com',
        'https://example.com?token=x',
        'https://example.com#frag',
      ]) {
        expect(BackendProvider.check(raw).error, BackendUrlError.malformed,
            reason: raw);
      }
    });

    test('an empty field is a request to clear, not a mistake', () {
      expect(BackendProvider.check('   ').error, BackendUrlError.empty);
    });
  });

  group('BackendProvider persistence', () {
    test('a fresh install is offered the default server, not connected to it',
        () async {
      SharedPreferences.setMockInitialValues({});
      expect(BackendProvider.seed, isEmpty,
          reason: 'tests must not be run with --dart-define=BACKEND_URL');
      final start = await BackendProvider.load();
      expect(start.url, isNull);
      expect(start.offersDefault, isTrue);
      final provider =
          BackendProvider(start.url, offersDefault: start.offersDefault);
      expect(provider.isConfigured, isFalse);
      expect(provider.baseUrl, isNull);
      expect(provider.offersDefault, isTrue);
      expect(provider.canConnect, isTrue);
      // Nothing was written: declining the consent screen leaves the offer.
      final prefs = await SharedPreferences.getInstance();
      expect(prefs.getString('backendUrl'), isNull);
    });

    test('an upgraded install keeps its stored server and is offered nothing',
        () async {
      SharedPreferences.setMockInitialValues(
          {'backendUrl': 'https://countscore.example.com'});
      final start = await BackendProvider.load();
      expect(start.url, 'https://countscore.example.com');
      expect(start.offersDefault, isFalse);
      final provider =
          BackendProvider(start.url, offersDefault: start.offersDefault);
      expect(provider.isConfigured, isTrue);
      expect(provider.offersDefault, isFalse);
      expect(provider.usesDefault, isFalse);
    });

    test('a server turned off stays off: the default is never offered',
        () async {
      SharedPreferences.setMockInitialValues({'backendUrl': ''});
      final start = await BackendProvider.load();
      expect(start.url, isNull);
      expect(start.offersDefault, isFalse);
      final provider =
          BackendProvider(start.url, offersDefault: start.offersDefault);
      expect(provider.canConnect, isFalse);
    });

    test('the default server is canonical, and choosing it ends the offer',
        () async {
      expect(BackendProvider.normalize(BackendProvider.defaultServer),
          BackendProvider.defaultServer);
      SharedPreferences.setMockInitialValues({});
      final provider = BackendProvider(null, offersDefault: true);
      await provider.setBaseUrl(BackendProvider.defaultServer);
      expect(provider.usesDefault, isTrue);
      expect(provider.offersDefault, isFalse);
      expect((await BackendProvider.load()).url, BackendProvider.defaultServer);
    });

    test('a saved URL survives a restart', () async {
      SharedPreferences.setMockInitialValues({});
      final provider = BackendProvider(null);
      await provider.setBaseUrl('https://countscore.example.com');
      expect(provider.isConfigured, isTrue);
      expect((await BackendProvider.load()).url,
          'https://countscore.example.com');
    });

    test('clearing switches the connected features back off', () async {
      SharedPreferences.setMockInitialValues(
          {'backendUrl': 'https://countscore.example.com'});
      final provider = BackendProvider((await BackendProvider.load()).url);
      expect(provider.isConfigured, isTrue);
      await provider.clear();
      expect(provider.isConfigured, isFalse);
      expect(provider.canConnect, isFalse);
      // Stored as empty rather than removed, so neither the build-time seed nor
      // the default server quietly reinstates a server the user removed.
      final start = await BackendProvider.load();
      expect(start.url, isNull);
      expect(start.offersDefault, isFalse);
    });

    test('testConnection is false when nothing is configured', () async {
      expect(await BackendProvider(null).testConnection(), isFalse);
    });
  });
}
