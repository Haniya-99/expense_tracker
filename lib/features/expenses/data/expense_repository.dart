import '../models/expense.dart';

class ExpenseRepository {
  List<Expense> _expenses = [
    Expense(
      id: '1',
      title: 'Weekly Groceries',
      amount: 1250.00,
      category: ExpenseCategory.food,
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    Expense(
      id: '2',
      title: 'Ethio Telecom Internet',
      amount: 850.00,
      category: ExpenseCategory.bills,
      date: DateTime.now().subtract(const Duration(days: 2)),
    ),
    Expense(
      id: '3',
      title: 'Ride / Taxi Fare',
      amount: 320.00,
      category: ExpenseCategory.transport,
      date: DateTime.now(),
    ),
  ];

  Future<List<Expense>> fetchExpenses() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_expenses);
  }

  Future<void> addExpense(Expense expense) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _expenses = [expense, ..._expenses];
  }

  Future<void> updateExpense(Expense updated) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _expenses = [
      for (final item in _expenses)
        if (item.id == updated.id) updated else item,
    ];
  }

  Future<void> deleteExpense(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _expenses = _expenses.where((item) => item.id != id).toList();
  }
}
