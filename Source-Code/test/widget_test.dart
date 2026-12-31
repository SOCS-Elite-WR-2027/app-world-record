import 'package:flutter_test/flutter_test.dart';

import 'package:tollmate/app.dart';

void main() {
  testWidgets('App shell renders navigation', (tester) async {
    await tester.pumpWidget(const TollMateApp());
    expect(find.text('TollMate'), findsOneWidget);
    expect(find.text('Estimate'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Guide'), findsOneWidget);
  });
}
