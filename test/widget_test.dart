import 'package:apex_one/app/apex_one_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('abre o painel após a tela de abertura', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApexOneApp());

    expect(find.text('Apex One'), findsOneWidget);
    expect(
      find.text('Seu dinheiro organizado com calma e clareza.'),
      findsOneWidget,
    );
    expect(find.text('Carteira digital demonstrativa'), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.text('Olá, Isaias'), findsOneWidget);
    expect(find.text('Seu dinheiro, em boas mãos.'), findsOneWidget);
    expect(find.text('R\$ 8.540,20'), findsOneWidget);
    expect(find.text('Despesas recentes'), findsOneWidget);
    expect(
      find.text('Seu dinheiro organizado com calma e clareza.'),
      findsNothing,
    );
  });

  testWidgets('adiciona um novo cartão na frente da pilha', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApexOneApp());

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    await tester.tap(find.text('+ Adicionar'));
    await tester.pumpAndSettle();

    expect(find.text('Adicionar cartão'), findsNWidgets(2));
    expect(find.text('Informe os dados do seu cartão.'), findsOneWidget);

    final fields = find.byType(TextField);

    expect(fields, findsNWidgets(3));

    await tester.enterText(fields.at(0), '4111111111111111');
    await tester.enterText(fields.at(1), '1299');
    await tester.enterText(fields.at(2), '123');

    await tester.pump();

    expect(find.text('VISA'), findsWidgets);
    expect(find.text('4111 1111 1111 1111'), findsOneWidget);
    expect(find.text('12/99'), findsOneWidget);

    await tester.tap(find.text('Adicionar cartão').last);
    await tester.pump();

    expect(find.text('Adicionando seu cartão...'), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 1600));
    await tester.pumpAndSettle();

    expect(find.text('•••• 1111'), findsOneWidget);
    expect(
      find.text('Cartão final 1111 adicionado com sucesso.'),
      findsOneWidget,
    );
  });
}
