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
        background: Container(
          color: Theme.of(context).colorScheme.error.withOpacity(0.75),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          alignment: Alignment.centerRight,
          padding: const EdgeInsets.only(right: 20),
          child: const Icon(Icons.delete, color: Colors.white,),
        ),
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