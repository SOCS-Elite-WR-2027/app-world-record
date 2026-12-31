import 'package:flutter_test/flutter_test.dart';

import 'package:tollmate/app.dart';

void main() {
  testWidgets('Bottom navigation switches across all 5 tabs', (tester) async {
    await tester.pumpWidget(
      const TollMateApp(showSplash: false, showOnboarding: false, showAuth: false),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Trips'), findsOneWidget);
    expect(find.text('Transactions'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);

    await tester.tap(find.text('Trips'));
    await tester.pumpAndSettle();
    expect(find.text('Recent journeys'), findsOneWidget);

    await tester.tap(find.text('Transactions'));
    await tester.pumpAndSettle();
    expect(find.text('Khalapur Toll Plaza'), findsOneWidget);

    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();
    expect(find.text('Monthly spend'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('TollMate Driver'), findsOneWidget);
  });
}
