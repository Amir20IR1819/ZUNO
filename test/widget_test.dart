
import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/main.dart';

void main() {
  testWidgets('ZUNO application starts successfully', (tester) async {
    await tester.pumpWidget(const ZunoApp());

    expect(find.text('ZUNO'), findsWidgets);
    expect(find.text('Business Overview'), findsOneWidget);
    expect(find.text('Sales'), findsOneWidget);
    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Customers'), findsOneWidget);
  });
}
