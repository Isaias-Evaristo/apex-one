import 'package:material_ui/material_ui.dart';

class ExpenseModel {
  const ExpenseModel({
    required this.title,
    required this.date,
    required this.amount,
    required this.icon,
  });

  final String title;
  final String date;
  final double amount;
  final IconData icon;
}
