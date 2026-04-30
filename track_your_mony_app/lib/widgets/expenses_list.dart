import 'package:flutter/material.dart';
import 'package:track_your_mony_app/models/expense.dart';
import 'package:track_your_mony_app/widgets/expense_item.dart';

class ExpensesList extends StatelessWidget {
  const ExpensesList({
    super.key,
    required this.expenses,
    this.onRemoveExpense});
  final void Function(Expense expense)? onRemoveExpense;
  
  final List<Expense> expenses;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: expenses.length,
      itemBuilder: (context, index) => Dismissible(
        key: ValueKey(expenses[index]),
        onDismissed: (direction) {
          if (onRemoveExpense != null) {
            onRemoveExpense!(expenses[index]);
          }
        },
        child: ExpenseItem(expense: expenses[index])),
    );

    }
}