import 'package:apex_one/app/apex_one_app.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const String _splashSlogan =
    'Envie, gaste e acompanhe cada cartão —\n'
    'toda a sua vida financeira em um só lugar.';

Future<void> _finishSplash(WidgetTester tester) async {
  // Avança todos os quadros da animação de abertura.
  await tester.pumpAndSettle();

  // Avança a espera de 150 ms feita antes da navegação.
  await tester.pump(const Duration(milliseconds: 151));

  // Conclui a transição para a Home.
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('abre o painel após a tela de abertura', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApexOneApp());

    expect(find.text('Apex One'), findsOneWidget);
    expect(find.text(_splashSlogan), findsOneWidget);

    await _finishSplash(tester);

    expect(find.text('Olá, Isaias'), findsOneWidget);
    expect(find.text('Seu dinheiro, em boas mãos.'), findsOneWidget);
    expect(find.text('R\$ 8.540,20'), findsOneWidget);
    expect(find.text('Despesas recentes'), findsOneWidget);
    expect(find.text('Apex One'), findsNothing);
    expect(find.text(_splashSlogan), findsNothing);
  });

  testWidgets('adiciona um novo cartão mantendo o saldo anterior', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApexOneApp());

    await _finishSplash(tester);

    expect(find.text('R\$ 8.540,20'), findsOneWidget);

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
    expect(find.text('R\$ 8.540,20'), findsOneWidget);
    expect(find.text('R\$ 0,00'), findsNothing);
    expect(
      find.text('Cartão final 1111 adicionado com sucesso.'),
      findsOneWidget,
    );
  });
}
