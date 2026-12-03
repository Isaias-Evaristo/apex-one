import 'package:apex_one/core/theme/app_colors.dart';
import 'package:apex_one/models/expense_model.dart';
import 'package:material_ui/material_ui.dart';

class ExpenseTile extends StatelessWidget {
  const ExpenseTile({
    required this.expense,
    super.key,
    this.showDivider = true,
  });

  final ExpenseModel expense;
  final bool showDivider;

  @override
  Widget build(BuildContext context) {
    final categoryColor = _categoryColor(expense.title);

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: categoryColor.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(expense.icon, color: categoryColor, size: 22),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      expense.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.ink,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      expense.date,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: AppColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '- ${_formatCurrency(expense.amount)}',
                style: const TextStyle(
                  color: Color(0xFFC94F55),
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        if (showDivider) const Divider(indent: 74, color: AppColors.border),
      ],
    );
  }
}

Color _categoryColor(String title) {
  return switch (title) {
    'Aluguel' => AppColors.cardPlum,
    'Internet' => AppColors.cardSlate,
    'Supermercado' => AppColors.cardCopper,
    'Energia elétrica' => const Color(0xFFD39B24),
    'Café e lanches' => const Color(0xFF9A6642),
    'Academia' => const Color(0xFF347E74),
    'Telefone' => const Color(0xFF4169A8),
    'Assinaturas' => const Color(0xFF805AA3),
    'Plano de saúde' => const Color(0xFF378263),
    'Restaurante' => const Color(0xFFB85D48),
    'Combustível' => const Color(0xFF647079),
    _ => AppColors.accent,
  };
}

String _formatCurrency(double value) {
  final parts = value.toStringAsFixed(2).split('.');
  final digits = parts.first;
  final buffer = StringBuffer();

  for (var index = 0; index < digits.length; index++) {
    final remainingDigits = digits.length - index;

    buffer.write(digits[index]);

    if (remainingDigits > 1 && remainingDigits % 3 == 1) {
      buffer.write('.');
    }
  }

  return 'R\$ ${buffer.toString()},${parts.last}';
}
