import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:zenmart_pro/theme/app_theme.dart';
import 'package:zenmart_pro/widgets/primary_button.dart';

void main() {
  testWidgets('PrimaryButton renders label and responds to tap',
      (WidgetTester tester) async {
    var tapped = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        home: Scaffold(
          body: PrimaryButton(
            label: 'Login',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Login'), findsOneWidget);

    await tester.tap(find.text('Login'));
    await tester.pump();

    expect(tapped, isTrue);
  });
}
