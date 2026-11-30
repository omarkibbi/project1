
import 'package:flutter_test/flutter_test.dart';
import 'package:project1/main.dart';

void main() {
  testWidgets('Home page test', (tester) async {
    await tester.pumpWidget(ConversionApp());

    expect(find.text('ConversionApp'), findsOneWidget);
    expect(find.text('Currency'), findsOneWidget);
    expect(find.text('Length'), findsOneWidget);
    expect(find.text('Weight'), findsOneWidget);
    expect(find.text('Speed'), findsOneWidget);
  });
}
