
import 'package:flutter_test/flutter_test.dart';
import 'package:zuno/main.dart';

void main() {
  testWidgets('ZUNO application starts successfully', (tester) async {
    await tester.pumpWidget(const ZunoApp());

    expect(find.text('ZUNO'), findsOneWidget);
    expect(
      find.text('One Platform. Every Business.'),
      findsOneWidget,
    );
    expect(find.text('YOUR BUSINESS PLATFORM'), findsOneWidget);
  });
}
