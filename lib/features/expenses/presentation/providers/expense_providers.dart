import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/expense_repository.dart';
import '../../models/expense.dart';

// 1. Repository Dependency Injection Provider
final expenseRepositoryProvider = Provider<ExpenseRepository>((ref) {
  return ExpenseRepository();
});

// 2. AsyncNotifierProvider managing the list of expenses with AsyncValue
class ExpensesNotifier extends AsyncNotifier<List<Expense>> {
  @override
  Future<List<Expense>> build() async {
    return ref.read(expenseRepositoryProvider).fetchExpenses();
  }

  Future<void> addExpense(Expense expense) async {
    final previous = state.value ?? [];
    state = AsyncData([expense, ...previous]);
    try {
      await ref.read(expenseRepositoryProvider).addExpense(expense);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> updateExpense(Expense updated) async {
    final previous = state.value ?? [];
    state = AsyncData([
      for (final e in previous)
        if (e.id == updated.id) updated else e,
    ]);
    try {
      await ref.read(expenseRepositoryProvider).updateExpense(updated);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> deleteExpense(String id) async {
    final previous = state.value ?? [];
    state = AsyncData(previous.where((e) => e.id != id).toList());
    try {
      await ref.read(expenseRepositoryProvider).deleteExpense(id);
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> retry() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(expenseRepositoryProvider).fetchExpenses(),
    );
  }
}

final expensesProvider =
    AsyncNotifierProvider<ExpensesNotifier, List<Expense>>(
  ExpensesNotifier.new,
);

// 3. NotifierProvider for Selected Category Filter (null = All)
class SelectedCategoryNotifier extends Notifier<ExpenseCategory?> {
  @override
  ExpenseCategory? build() => null;

  void select(ExpenseCategory? category) {
    state = category;
  }
}

final selectedCategoryProvider =
    NotifierProvider<SelectedCategoryNotifier, ExpenseCategory?>(
  SelectedCategoryNotifier.new,
);

// 4. Derived Provider: Filtered Expenses List
final filteredExpensesProvider = Provider<AsyncValue<List<Expense>>>((ref) {
  final expensesAsync = ref.watch(expensesProvider);
  final selectedCategory = ref.watch(selectedCategoryProvider);

  return expensesAsync.whenData((expenses) {
    if (selectedCategory == null) return expenses;
    return expenses.where((e) => e.category == selectedCategory).toList();
  });
});

// 5. Derived Provider: Running Total (automatically updates)
final totalSpentProvider = Provider<double>((ref) {
  final filteredAsync = ref.watch(filteredExpensesProvider);
  return filteredAsync.maybeWhen(
    data: (expenses) => expenses.fold(0.0, (sum, item) => sum + item.amount),
    orElse: () => 0.0,
  );
});
