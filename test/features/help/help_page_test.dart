import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playpoker/features/help/help_page.dart';

void main() {
  testWidgets('documents every app tab and shared game settings', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 3400);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: HelpPage())),
    );

    for (final title in [
      'Card Backs',
      'Five Card',
      'Draw',
      'Stud',
      'Stud7',
      "Hold'em",
      'Settings and Betting',
      'Teach Mode',
      'Virtual Chips and Progress',
      'Information',
      'Privacy Policy',
      'Help',
    ]) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.textContaining('pre-flop'), findsOneWidget);
    expect(
      find.textContaining('Choose a game tab and select Deal'),
      findsOneWidget,
    );
    expect(find.textContaining('computer play continues'), findsOneWidget);
    expect(find.textContaining('Reset funds to defaults'), findsOneWidget);
    expect(
      find.textContaining('Check passes without wagering'),
      findsOneWidget,
    );
    expect(
      find.textContaining('configured ante rather than blinds'),
      findsOneWidget,
    );
    expect(find.textContaining('guidance, not a guarantee'), findsOneWidget);
    expect(
      find.textContaining('app version, package, platform, orientation'),
      findsOneWidget,
    );
    expect(find.text('Getting Started'), findsOneWidget);
    expect(find.text('Games'), findsOneWidget);
    expect(find.text('Table Options'), findsOneWidget);
    expect(find.text('Quick tips'), findsOneWidget);
    expect(find.textContaining('Deal Card N button'), findsOneWidget);
    expect(
      find.textContaining('Draw N and Stand Pat buttons appear'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Deal Hole Cards for the pre-flop'),
      findsOneWidget,
    );
    expect(find.textContaining('posts only the app name'), findsOneWidget);
    expect(
      find.textContaining('tap your five cards to reveal'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Help work without a connection'),
      findsOneWidget,
    );
    expect(
      find.textContaining('appdata.csv only after you confirm'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Privacy Policy icon in the app bar'),
      findsOneWidget,
    );
    expect(
      find.textContaining('virtual chips only; there is no real-money'),
      findsOneWidget,
    );
  });
}
