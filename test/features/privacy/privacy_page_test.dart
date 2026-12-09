import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:playpoker/features/privacy/privacy_page.dart';

void main() {
  testWidgets('documents the privacy policy sections', (tester) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(800, 3000);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPhysicalSize);

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: PrivacyPage())),
    );

    expect(
      find.text('Privacy Policy and Warranty for StefanRonnkvist.com'),
      findsOneWidget,
    );
    expect(
      find.text('Effective Date: ${PrivacyPage.effectiveDate}'),
      findsOneWidget,
    );

    for (final title in [
      'Information Collection',
      'Data Storage',
      'How Information Is Used',
      'Information Sharing',
      'Third-Party Services',
      'Projects',
      'Warranty Disclaimer',
      'Policy Changes',
    ]) {
      expect(find.text(title), findsOneWidget);
    }

    expect(
      find.textContaining('your name, email address'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Game preferences and Five Card progress are stored locally'),
      findsOneWidget,
    );
    expect(
      find.textContaining('app identity report contains the developer'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Personal information is not sold or rented'),
      findsOneWidget,
    );
    expect(
      find.textContaining('provided as is, without warranties'),
      findsOneWidget,
    );

    // Projects are listed with the package name used by the published policy.
    expect(find.text('Poker Player'), findsOneWidget);
    expect(
      find.text('Package: com.stefanronnkvist.playpoker'),
      findsOneWidget,
    );
    expect(find.textContaining('Package: '), findsNWidgets(9));
  });
}
