import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:playpoker/app/app_metadata.dart';
import 'package:playpoker/app/home_tabs_page.dart';
import 'package:playpoker/features/five_card/five_card_state_store.dart';
import 'package:playpoker/features/help/privacy_policy_tab.dart';

void main() {
  group('Privacy Policy button', () {
    test('policy text carries all sections', () {
      expect(privacyPolicySections.map((section) => section.$1).toList(), [
        'Information Collection',
        'Data Storage',
        'Third-Party Services',
        'Warranty Disclaimer',
        'Policy Changes',
      ]);
    });

    testWidgets('app bar button opens the dialog with app metadata', (
      tester,
    ) async {
      // Wide enough for all eight tabs to fit without scrolling.
      tester.view.devicePixelRatio = 1;
      tester.view.physicalSize = const Size(1200, 800);
      addTearDown(tester.view.resetDevicePixelRatio);
      addTearDown(tester.view.resetPhysicalSize);

      await tester.pumpWidget(
        MaterialApp(
          home: HomeTabsPage(
            selectedCardBackIndex: 0,
            onCardBackSelected: (_) {},
            fiveCardStateStore: _MemoryFiveCardStateStore(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Go to Help first so a tab change would be visible.
      await tester.tap(find.text('Help'));
      await tester.pumpAndSettle();
      expect(find.text('Poker Player Help'), findsOneWidget);

      await tester.tap(find.byTooltip('Privacy Policy'));
      await tester.pumpAndSettle();

      expect(find.byType(PrivacyPolicyPage), findsOneWidget);
      expect(find.text('Information Collection'), findsOneWidget);
      expect(find.text('Policy Changes'), findsOneWidget);
      expect(find.text('Programmer'), findsOneWidget);
      expect(find.text(appDeveloper), findsOneWidget);
      expect(find.text('Package name'), findsOneWidget);
      expect(find.text(appPackageName), findsOneWidget);
      expect(find.text('Version'), findsOneWidget);
      expect(find.text(appVersion), findsOneWidget);
      expect(find.text('Date updated'), findsOneWidget);
      expect(find.text(resolveBuildDate()), findsOneWidget);

      await tester.tap(find.byTooltip('Close and return to the app'));
      await tester.pumpAndSettle();

      expect(find.byType(PrivacyPolicyPage), findsNothing);
      // Still on the Help tab, not the first tab.
      expect(find.text('Poker Player Help'), findsOneWidget);
    });

    test('appVersion matches pubspec.yaml', () {
      final pubspec = File('pubspec.yaml').readAsStringSync();
      final version = pubspec
          .split('\n')
          .map(parsePubspecVersion)
          .firstWhere((value) => value != null, orElse: () => null);
      expect(version, isNotNull);
      expect(appVersion, version);
    });
  });
}

class _MemoryFiveCardStateStore implements FiveCardStateStore {
  String? value;

  @override
  Future<String?> read() async => value;

  @override
  Future<void> remove() async => value = null;

  @override
  Future<void> write(String value) async => this.value = value;
}
