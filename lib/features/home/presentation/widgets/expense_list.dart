import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/features/home/presentation/widgets/expense_tile.dart';
import 'package:apex_one/models/expense_model.dart';
import 'package:apex_one/state/expenses_notifier.dart';
import 'package:material_ui/material_ui.dart';

class ExpenseList extends StatefulWidget {
  const ExpenseList({super.key});

  @override
  State<ExpenseList> createState() => _ExpenseListState();
}

class _ExpenseListState extends State<ExpenseList> {
  final ExpensesNotifier _expensesNotifier = ExpensesNotifier();

  @override
  void dispose() {
    _expensesNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<List<ExpenseModel>>(
      valueListenable: _expensesNotifier,
      builder: (context, expenses, child) {
        if (expenses.isEmpty) {
          return const _EmptyExpensesState();
        }

        return Container(
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.border),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0D15191E),
                blurRadius: 18,
                offset: Offset(0, 8),
              ),
            ],
          ),
          child: Column(
            children: [
              for (var index = 0; index < expenses.length; index++)
                ExpenseTile(
                  expense: expenses[index],
                  showDivider: index != expenses.length - 1,
                ),
            ],
          ),
        );
      },
    );
  }
}

class _EmptyExpensesState extends StatelessWidget {
  const _EmptyExpensesState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 36),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            color: AppColors.textMuted,
            size: 38,
          ),
          SizedBox(height: 14),
          Text(
            'Tudo tranquilo por aqui',
            style: TextStyle(
              color: AppColors.ink,
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Suas despesas aparecerão neste espaço.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
