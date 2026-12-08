import 'dart:convert';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:playpoker/features/privacy/privacy_kit.dart';

void main() {
  setUp(() {
    resetPrivacyVariablesForTesting();
  });

  group('Privacy variables boot capture', () {
    test('default privacy variables are populated before and after boot', () {
      expect(appDeveloper, equals('Stefan Ronnkvist'));
      expect(appDisplayName, equals('Poker Player'));
      expect(appPackageName, equals('com.stefanronnkvist.paid.playpoker'));
      expect(privacyPolicyEffectiveDate, matches(r'^\d{2}/\d{2}/\d{4}$'));
      expect(appBuildDate, equals(privacyPolicyEffectiveDate));
    });

    test(
      'captureBootVariables captures custom PackageInfo and boot date',
      () async {
        PackageInfo.setMockInitialValues(
          appName: 'Test Poker',
          packageName: 'com.test.poker',
          version: '1.2.3',
          buildNumber: '456',
          buildSignature: '',
        );
        final customBootDate = DateTime(2026, 7, 15);
        await captureBootVariables(bootDate: customBootDate);

        expect(appDeveloper, equals('Stefan Ronnkvist'));
        expect(appDisplayName, equals('Test Poker'));
        expect(appPackageName, equals('com.test.poker'));
        expect(privacyPolicyEffectiveDate, equals('07/15/2026'));

        expect(PrivacyKit.appDeveloper, equals('Stefan Ronnkvist'));
        expect(PrivacyKit.appDisplayName, equals('Test Poker'));
        expect(PrivacyKit.appPackageName, equals('com.test.poker'));
        expect(PrivacyKit.privacyPolicyEffectiveDate, equals('07/15/2026'));
        expect(PrivacyKit.appBuildDate, equals('07/15/2026'));
      },
    );

    test(
      'captureBootVariables with fallback when platform info is empty',
      () async {
        final emptyInfo = PackageInfo(
          appName: '',
          packageName: '',
          version: '',
          buildNumber: '',
        );
        await captureBootVariables(packageInfo: emptyInfo);

        expect(appDeveloper, equals('Stefan Ronnkvist'));
        expect(appDisplayName, equals('Poker Player'));
        expect(appPackageName, equals('com.stefanronnkvist.paid.playpoker'));
      },
    );

    test('captureBootVariables ensures package name is the full package name when given short or placeholder name', () async {
      final shortInfo = PackageInfo(
        appName: 'Poker Player',
        packageName: 'playpoker',
        version: '0.1.41',
        buildNumber: '42',
      );
      await captureBootVariables(packageInfo: shortInfo);
      expect(appPackageName, equals('com.stefanronnkvist.paid.playpoker'));

      final templateInfo = PackageInfo(
        appName: 'Poker Player',
        packageName: 'com.example.playpoker',
        version: '0.1.41',
        buildNumber: '42',
      );
      await captureBootVariables(packageInfo: templateInfo);
      expect(appPackageName, equals('com.stefanronnkvist.paid.playpoker'));
    });

    test('isFullPackageName and resolveFullPackageName validate full package names', () {
      expect(isFullPackageName('com.stefanronnkvist.paid.playpoker'), isTrue);
      expect(isFullPackageName('com.test.poker'), isTrue);
      expect(isFullPackageName('playpoker'), isFalse);
      expect(isFullPackageName('com.example.playpoker'), isFalse);
      expect(isFullPackageName(''), isFalse);

      expect(
        resolveFullPackageName('playpoker'),
        equals('com.stefanronnkvist.paid.playpoker'),
      );
      expect(
        resolveFullPackageName('com.example.playpoker'),
        equals('com.stefanronnkvist.paid.playpoker'),
      );
      expect(
        resolveFullPackageName('com.test.poker'),
        equals('com.test.poker'),
      );
    });

    test('setters allow manual assignment of privacy variables', () {
      appDeveloper = 'Custom Developer';
      appDisplayName = 'Custom App';
      appPackageName = 'com.custom.app';
      privacyPolicyEffectiveDate = '01/01/2027';

      expect(appDeveloper, equals('Custom Developer'));
      expect(appDisplayName, equals('Custom App'));
      expect(appPackageName, equals('com.custom.app'));
      expect(privacyPolicyEffectiveDate, equals('01/01/2027'));
      expect(appBuildDate, equals('01/01/2027'));
    });

    test(
      'postAppData sends captured privacy variables in HTTP payload',
      () async {
        PackageInfo.setMockInitialValues(
          appName: 'Poker Player',
          packageName: 'com.stefanronnkvist.paid.playpoker',
          version: '0.1.41',
          buildNumber: '42',
          buildSignature: '',
        );
        await captureBootVariables(bootDate: DateTime(2026, 12, 6));

        Map<String, String>? capturedBody;
        final mockClient = MockClient((request) async {
          if (request.url.toString() == appDataEndpoint) {
            capturedBody = request.bodyFields;
            return http.Response('OK', 200);
          }
          return http.Response('Not Found', 404);
        });

        final success = await postAppData(client: mockClient);
        expect(success, isTrue);
        expect(capturedBody, isNotNull);
        expect(capturedBody!['developer'], equals('Stefan Ronnkvist'));
        expect(capturedBody!['appName'], equals('Poker Player'));
        expect(
          capturedBody!['packageName'],
          equals('com.stefanronnkvist.paid.playpoker'),
        );
        expect(capturedBody!['buildDate'], equals('12/06/2026'));
      },
    );

    test('fetchCurrentAppData falls back to captured privacy variables on network error', () async {
      PackageInfo.setMockInitialValues(
        appName: 'Poker Player',
        packageName: 'com.stefanronnkvist.paid.playpoker',
        version: '0.1.41',
        buildNumber: '42',
        buildSignature: '',
      );
      await captureBootVariables(bootDate: DateTime(2026, 12, 6));

      final mockClient = MockClient((request) async {
        throw Exception('Offline');
      });

      final currentApp = await fetchCurrentAppData(client: mockClient);
      expect(currentApp.developer, equals('Stefan Ronnkvist'));
      expect(currentApp.appName, equals('Poker Player'));
      expect(
        currentApp.packageName,
        equals('com.stefanronnkvist.paid.playpoker'),
      );
      expect(currentApp.buildDate, equals('12/06/2026'));
    });

    test(
      'fetchCurrentAppData finds entry in remote CSV when present',
      () async {
        PackageInfo.setMockInitialValues(
          appName: 'Poker Player',
          packageName: 'com.stefanronnkvist.paid.playpoker',
          version: '0.1.41',
          buildNumber: '42',
          buildSignature: '',
        );
        const csvContent = '''developer,app_name,package_name,build_date
"Stefan Ronnkvist","Poker Player",com.stefanronnkvist.paid.playpoker,12/06/2026
''';
        final mockClient = MockClient((request) async {
          if (request.url.toString() == projectsCsvUrl) {
            return http.Response.bytes(utf8.encode(csvContent), 200);
          }
          return http.Response('Not Found', 404);
        });

        final currentApp = await fetchCurrentAppData(client: mockClient);
        expect(currentApp.developer, equals('Stefan Ronnkvist'));
        expect(currentApp.appName, equals('Poker Player'));
        expect(
          currentApp.packageName,
          equals('com.stefanronnkvist.paid.playpoker'),
        );
        expect(currentApp.buildDate, equals('12/06/2026'));
      },
    );

    testWidgets('PrivacyTab widget renders policy content', (tester) async {
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(800, 3000);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      final mockClient = MockClient((request) async {
        const csvContent = '''developer,app_name,package_name,build_date
"Stefan Ronnkvist","Poker Player",com.stefanronnkvist.paid.playpoker,12/06/2026
''';
        return http.Response.bytes(utf8.encode(csvContent), 200);
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(body: PrivacyKit.policyTab(client: mockClient)),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Privacy Policy and Warranty'), findsOneWidget);
      expect(
        find.byKey(const ValueKey('privacy-policy-panel')),
        findsOneWidget,
      );
      expect(find.text('Information Collection'), findsOneWidget);
      expect(find.text('Data Storage'), findsOneWidget);
    });
  });
}
