import 'package:apex_one/models/expense_model.dart';
import 'package:material_ui/material_ui.dart';

class ExpensesNotifier extends ValueNotifier<List<ExpenseModel>> {
  ExpensesNotifier()
    : super(const [
        ExpenseModel(
          title: 'Aluguel',
          date: '02 de março de 2025',
          amount: 1250,
          icon: Icons.home_work_rounded,
        ),
        ExpenseModel(
          title: 'Internet',
          date: '03 de março de 2025',
          amount: 99.90,
          icon: Icons.wifi_rounded,
        ),
        ExpenseModel(
          title: 'Supermercado',
          date: '04 de março de 2025',
          amount: 286.40,
          icon: Icons.shopping_bag_rounded,
        ),
        ExpenseModel(
          title: 'Energia elétrica',
          date: '05 de março de 2025',
          amount: 132.50,
          icon: Icons.bolt_rounded,
        ),
        ExpenseModel(
          title: 'Café e lanches',
          date: '06 de março de 2025',
          amount: 24.90,
          icon: Icons.coffee_rounded,
        ),
        ExpenseModel(
          title: 'Academia',
          date: '07 de março de 2025',
          amount: 59,
          icon: Icons.fitness_center_rounded,
        ),
        ExpenseModel(
          title: 'Telefone',
          date: '08 de março de 2025',
          amount: 45,
          icon: Icons.phone_iphone_rounded,
        ),
        ExpenseModel(
          title: 'Assinaturas',
          date: '10 de março de 2025',
          amount: 17.99,
          icon: Icons.subscriptions_rounded,
        ),
        ExpenseModel(
          title: 'Plano de saúde',
          date: '11 de março de 2025',
          amount: 210,
          icon: Icons.health_and_safety_rounded,
        ),
        ExpenseModel(
          title: 'Restaurante',
          date: '12 de março de 2025',
          amount: 96.40,
          icon: Icons.restaurant_rounded,
        ),
        ExpenseModel(
          title: 'Combustível',
          date: '14 de março de 2025',
          amount: 72.30,
          icon: Icons.local_gas_station_rounded,
        ),
      ]);
}
