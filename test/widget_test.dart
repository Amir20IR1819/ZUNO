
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
    expect(find.text('Inventory'), findsNWidgets(2));
    expect(find.text('Customers'), findsNWidgets(2));
    expect(find.text('Purchasing'), findsOneWidget);
    expect(find.text('Accounting'), findsOneWidget);
    expect(find.text('Visitors'), findsOneWidget);
    expect(find.text('Reports'), findsOneWidget);
    expect(find.text('AI Assistant'), findsOneWidget);
  });

  testWidgets('ZUNO mobile navigation switches between modules', (
    tester,
  ) async {
    await tester.pumpWidget(const ZunoApp());

    // Open Sales.
    await tester.tap(find.text('Sales').last);
    await tester.pumpAndSettle();

    expect(
      find.text('This module is being prepared.'),
      findsOneWidget,
    );

    // Open Inventory.
    await tester.tap(find.text('Inventory').last);
    await tester.pumpAndSettle();

    expect(find.text('Inventory'), findsNWidgets(2));
    expect(
      find.text('This module is being prepared.'),
      findsOneWidget,
    );

    // Open the More menu.
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();

    expect(find.text('ZUNO Modules'), findsOneWidget);

    // Open Customers from the More menu.
    await tester.tap(find.text('Customers').last);
    await tester.pumpAndSettle();

    expect(find.text('Customers'), findsOneWidget);
    expect(
      find.text('This module is being prepared.'),
      findsOneWidget,
    );
  });
}
