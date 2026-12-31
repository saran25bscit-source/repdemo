import 'package:flutter_test/flutter_test.dart';

import 'package:shiftaid/app.dart';

void main() {
  testWidgets('Splash screen renders ShiftAid branding', (tester) async {
    await tester.pumpWidget(const ShiftAidApp());
    expect(find.text('ShiftAid'), findsOneWidget);
    expect(find.text('Loading workspace...'), findsOneWidget);
  });
}
