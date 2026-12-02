import 'package:apex_one/app/apex_one_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('abre o painel após a tela de abertura', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApexOneApp());

    expect(find.text('Apex One'), findsOneWidget);
    expect(find.text('Sua vida financeira, com clareza.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Olá, Isaias'), findsOneWidget);
    expect(find.text('Bem-vindo ao Apex One'), findsOneWidget);
    expect(find.text(r'R$ 8.540,20'), findsOneWidget);
    expect(find.text('Despesas recentes'), findsOneWidget);
    expect(find.text('Sua vida financeira, com clareza.'), findsNothing);
  });
}
