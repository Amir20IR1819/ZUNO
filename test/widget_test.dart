
import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/main.dart';

void main() {
  testWidgets('ZUNO application starts successfully', (tester) async {
    await tester.pumpWidget(const ZunoApp());

    expect(find.text('ZUNO'), findsOneWidget);
    expect(find.text('Business overview'), findsOneWidget);
    expect(find.text('Business performance'), findsOneWidget);
    expect(find.text('Business modules'), findsOneWidget);

    expect(find.text('Sales'), findsNWidgets(2));
    expect(find.text('Inventory'), findsOneWidget);
    expect(find.text('Customers'), findsNWidgets(2));
    expect(find.text('Purchasing'), findsOneWidget);
    expect(find.text('Accounting'), findsOneWidget);
    expect(find.text('Visitors'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
    expect(find.text('AI Assistant'), findsOneWidget);
  });
}
