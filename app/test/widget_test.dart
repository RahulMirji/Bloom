import 'package:flutter_test/flutter_test.dart';

import 'package:orally/main.dart';

void main() {
  testWidgets('Onboarding screen renders with brand and CTA', (tester) async {
    await tester.pumpWidget(const OrallyApp());
    await tester.pump();

    expect(find.text('Orally'), findsOneWidget);
    expect(find.text('Advanced Care\nStarts Here'), findsOneWidget);
    expect(find.text('NEXT'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
  });
}
