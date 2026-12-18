// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:waitsafe/screens/check_in_prompt_screen.dart';

void main() {
  testWidgets('CheckInPromptScreen shows honest copy and fires callback',
      (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: CheckInPromptScreen(
          destination: 'Central Station',
          onConfirmSafe: () => tapped = true,
        ),
      ),
    );

    expect(find.text('Check-in due'), findsOneWidget);
    expect(find.text('Destination: Central Station'), findsOneWidget);
    expect(
      find.text(
        'Your trusted contacts will be alerted if you miss this check-in.',
      ),
      findsOneWidget,
    );
    expect(find.textContaining('protected'), findsNothing);

    await tester.tap(find.text("I'm safe"));
    await tester.pump();
    expect(tapped, isTrue);
  });
}
