import 'package:apex_one/app/apex_one_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('exibe a identidade do Apex One', (WidgetTester tester) async {
    await tester.pumpWidget(const ApexOneApp());

    expect(find.text('Apex One'), findsOneWidget);
    expect(find.text('Sua vida financeira, com clareza.'), findsOneWidget);
    expect(find.text('Carteira digital demonstrativa'), findsOneWidget);
  });
}
