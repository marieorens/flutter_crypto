
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_crypto/main.dart';

void main() {
  testWidgets('ShopVerse app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopVerseApp());

    expect(find.text('ShopVerse'), findsOneWidget);
    expect(find.text('Marketplace Bitcoin en Temps Réel'), findsOneWidget);
  });
}
