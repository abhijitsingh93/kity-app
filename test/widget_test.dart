import 'package:flutter_test/flutter_test.dart';

import 'package:kitty_manager/main.dart';

void main() {
  testWidgets('dashboard displays the local-first shell', (tester) async {
    await tester.pumpWidget(const KittyManagerApp());

    expect(find.text('Kitty Manager'), findsOneWidget);
    expect(find.text('Your kitty overview'), findsOneWidget);
    expect(find.text('₹1,00,000'), findsOneWidget);
    expect(find.text('Your records stay on this device.'), findsOneWidget);
  });
}
