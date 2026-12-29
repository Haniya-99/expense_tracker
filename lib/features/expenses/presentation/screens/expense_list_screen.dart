import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../models/expense.dart';
import '../providers/expense_providers.dart';
import '../widgets/budget_ring_painter.dart';
import 'add_edit_expense_screen.dart';

class ExpenseListScreen extends ConsumerWidget {
  const ExpenseListScreen({super.key});

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final allExpensesAsync = ref.watch(expensesProvider);
    final filteredExpensesAsync = ref.watch(filteredExpensesProvider);
    final totalSpent = ref.watch(totalSpentProvider);
    final selectedCategory = ref.watch(selectedCategoryProvider);

    final allExpenses = allExpensesAsync.value ?? [];

    return Scaffold(
      backgroundColor: const Color(0xFFE2E8F0),
      body: Center(
        child: Container(
          constraints: const BoxConstraints(maxWidth: 420),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F8FC),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(22, 44, 22, 64),
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFF3A67F6), Color(0xFF5A85FA)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(32),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color:
                                            Colors.white.withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: const Row(
                                        children: [
                                          Text(
                                            'Wallet',
                                            style: TextStyle(
                                              color: Colors.white70,
                                              fontSize: 12,
                                            ),
                                          ),
                                          SizedBox(width: 6),
                                          Text(
                                            '•  Monthly Tracker',
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      width: 38,
                                      height: 38,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFFFD8A8),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.person,
                                        color: Color(0xFF1E293B),
                                        size: 20,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 20),
                                const Text(
                                  'Hi Haniya,',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'this is your recent spending',
                                  style: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.85),
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Positioned(
                            left: 20,
                            right: 20,
                            bottom: -34,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(22),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF3A67F6)
                                        .withValues(alpha: 0.10),
                                    blurRadius: 20,
                                    offset: const Offset(0, 8),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFEEF3FF),
                                          borderRadius:
                                              BorderRadius.circular(14),
                                        ),
                                        child: const Icon(
                                          Icons.account_balance_wallet_rounded,
                                          color: Color(0xFF3A67F6),
                                          size: 22,
                                        ),
                                      ),
                                      const SizedBox(width: 12),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Text(
                                            'Total Spent',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Color(0xFF94A3B8),
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            '${totalSpent.toStringAsFixed(2)} ETB',
                                            style: const TextStyle(
                                              fontSize: 20,
                                              fontWeight: FontWeight.w800,
                                              color: Color(0xFF1E293B),
                                            ),
                                          ),
],
),
],
),
ElevatedButton.icon(
onPressed: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) =>
const AddEditExpenseScreen(),
),
);
},
icon: const Icon(Icons.add, size: 18),
label: const Text(
'Add Expense',
style: TextStyle(
fontWeight: FontWeight.w600,
fontSize: 13,
),
),
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF3A67F6),
foregroundColor: Colors.white,
elevation: 0,
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 12,
),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(14),
),
),
),
],
),
),
),
],
),
const SizedBox(height: 48),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 20),
child: Container(
padding: const EdgeInsets.all(18),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(24),
boxShadow: [
BoxShadow(
color: Colors.black.withValues(alpha: 0.03),
blurRadius: 14,
offset: const Offset(0, 4),
),
],
),
child: Row(
children: [
Expanded(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Row(
children: [
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 4,
),
decoration: BoxDecoration(
color: const Color(0xFFDCFCE7),
borderRadius:
BorderRadius.circular(8),
),
child: const Text(
'In Budget',
style: TextStyle(
color: Color(0xFF16A34A),
fontSize: 11,
fontWeight: FontWeight.w600,
),
),
),
const SizedBox(width: 6),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 4,
),
decoration: BoxDecoration(
color: const Color(0xFFE0E7FF),
borderRadius:
BorderRadius.circular(8),
),
child: Text(
selectedCategory?.label ?? 'All',
style: const TextStyle(
color: Color(0xFF3A67F6),
fontSize: 11,
fontWeight: FontWeight.w600,
),
),
),
],
),
const SizedBox(height: 14),
Row(
children: [
Container(
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
  color: const Color(0xFFDCFCE7),
borderRadius:
BorderRadius.circular(12),
),
child: const Icon(
Icons.pie_chart_rounded,
color: Color(0xFF16A34A),
size: 20,
),
),
const SizedBox(width: 10),
Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
'${allExpenses.length} Expenses',
style: const TextStyle(
fontWeight: FontWeight.w700,
fontSize: 15,
color: Color(0xFF1E293B),
),
),
const Text(
'Monthly Plan',
style: TextStyle(
fontSize: 12,
color: Color(0xFF94A3B8),
),
),
],
),
],
),
const SizedBox(height: 14),
const Divider(
height: 1,
color: Color(0xFFF1F5F9),
),
const SizedBox(height: 10),
const Text(
'Active until',
style: TextStyle(
fontSize: 11,
color: Color(0xFF94A3B8),
),
),
Text(
_formatDate(DateTime.now()),
style: const TextStyle(
fontSize: 13,
fontWeight: FontWeight.w700,
color: Color(0xFF1E293B),
),
),
],
),
),
const SizedBox(width: 12),
BudgetRingWidget(expenses: allExpenses),
],
),
),
),
const SizedBox(height: 20),
Padding(
padding: const EdgeInsets.symmetric(horizontal: 20),
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Text(
'Category Summary',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.w700,
color: Color(0xFF1E293B),
),
),
GestureDetector(
onTap: () => ref
.read(selectedCategoryProvider.notifier)
.select(null),
child: const Text(
'Show All',
style: TextStyle(
fontSize: 13,
fontWeight: FontWeight.w600,
color: Color(0xFF3A67F6),
),
),
),
],
),
),
const SizedBox(height: 12),
SizedBox(
height: 112,
child: ListView.builder(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 20),
itemCount: ExpenseCategory.values.length,
itemBuilder: (context, index) {
final cat = ExpenseCategory.values[index];
final catTotal = allExpenses
.where((e) => e.category == cat)
.fold(0.0, (sum, e) => sum + e.amount);
final isSelected = selectedCategory == cat;
return GestureDetector(
onTap: () => ref
.read(selectedCategoryProvider.notifier)
.select(isSelected ? null : cat),
child: Container(
width: 152,
margin: const EdgeInsets.only(right: 12),
padding: const EdgeInsets.all(14),
decoration: BoxDecoration(
color: Colors.white,
borderRadius: BorderRadius.circular(20),
border: Border.all(
color: isSelected
? const Color(0xFF3A67F6)
: Colors.transparent,
width: 1.8,
),
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
mainAxisAlignment:
MainAxisAlignment.spaceBetween,
children: [
Row(
children: [
Container(
padding: const EdgeInsets.all(8),
decoration: BoxDecoration(
color:
cat.color.withValues(alpha: 0.15),
borderRadius:
BorderRadius.circular(10),
),
child: Icon(
cat.icon,
color: cat.color,
size: 18,
),
),
const SizedBox(width: 8),
Expanded(
child: Text(
  cat.label,
overflow: TextOverflow.ellipsis,
style: const TextStyle(
fontWeight: FontWeight.w700,
fontSize: 13,
color: Color(0xFF1E293B),
),
),
),
],
),
Row(
mainAxisAlignment:
MainAxisAlignment.spaceBetween,
children: [
Text(
'${catTotal.toStringAsFixed(2)} ETB',
style: const TextStyle(
fontWeight: FontWeight.w800,
fontSize: 15,
color: Color(0xFF1E293B),
),
),
const Icon(
Icons.chevron_right_rounded,
size: 18,
color: Color(0xFF94A3B8),
),
],
),
],
),
),
);
},
),
),
const SizedBox(height: 18),
SizedBox(
height: 38,
child: ListView(
scrollDirection: Axis.horizontal,
padding: const EdgeInsets.symmetric(horizontal: 20),
children: [
Padding(
padding: const EdgeInsets.only(right: 8),
child: FilterChip(
label: const Text('All'),
selected: selectedCategory == null,
selectedColor: const Color(0xFF3A67F6),
backgroundColor: Colors.white,
side: BorderSide.none,
labelStyle: TextStyle(
color: selectedCategory == null
? Colors.white
: const Color(0xFF475569),
fontWeight: FontWeight.w600,
fontSize: 12,
),
checkmarkColor: Colors.white,
onSelected: (_) => ref
.read(selectedCategoryProvider.notifier)
.select(null),
),
),
...ExpenseCategory.values.map((category) {
final isSelected = selectedCategory == category;
return Padding(
padding: const EdgeInsets.only(right: 8),
child: FilterChip(
label: Text(category.label),
selected: isSelected,
selectedColor: const Color(0xFF3A67F6),
backgroundColor: Colors.white,
side: BorderSide.none,
labelStyle: TextStyle(
color: isSelected
? Colors.white
: const Color(0xFF475569),
fontWeight: FontWeight.w600,
fontSize: 12,
),
checkmarkColor: Colors.white,
onSelected: (_) => ref
.read(selectedCategoryProvider.notifier)
.select(isSelected ? null : category),
),
);
}),
],
),
),
const SizedBox(height: 16),
const Padding(
padding: EdgeInsets.symmetric(horizontal: 20),
child: Text(
'Recent Activity',
style: TextStyle(
fontSize: 16,
fontWeight: FontWeight.w700,
color: Color(0xFF1E293B),
),
),
),
const SizedBox(height: 10),
filteredExpensesAsync.when(
loading: () => const Padding(
padding: EdgeInsets.all(24),
child: Center(child: CircularProgressIndicator()),
),
error: (err, _) => Center(
child: Column(
children: [
Text('Error: $err'),
ElevatedButton(
onPressed: () => ref
.read(expensesProvider.notifier)
.retry(),
child: const Text('Retry'),
),
],
),
),
data: (expenses) {
if (expenses.isEmpty) {
return const Padding(
padding: EdgeInsets.all(24),
child: Center(
child: Text(
'No expenses in this category yet.',
style: TextStyle(color: Color(0xFF94A3B8)),
),
),
);
}
return ListView.builder(
shrinkWrap: true,
physics: const NeverScrollableScrollPhysics(),
padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
itemCount: expenses.length,
itemBuilder: (context, index) {
final expense = expenses[index];
return Padding(
padding: const EdgeInsets.only(bottom: 10),
child: Material(
color: Colors.white,
borderRadius: BorderRadius.circular(18),
child: InkWell(
borderRadius: BorderRadius.circular(18),
onTap: () {
Navigator.push(
context,
MaterialPageRoute(
builder: (_) => AddEditExpenseScreen(
expense: expense,
),
),
);
},
child: Padding(
padding: const EdgeInsets.symmetric(
horizontal: 14,
vertical: 12,
),
child: Row(
children: [
Container(
padding: const EdgeInsets.all(10),
decoration: BoxDecoration(
color: expense.category.color
.withValues(alpha: 0.14),
borderRadius:
BorderRadius.circular(12),
),
child: Icon(
expense.category.icon,
color: expense.category.color,
size: 20,
),
),
const SizedBox(width: 12),
Expanded(
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
expense.title,
style: const TextStyle(
fontWeight: FontWeight.w700,
fontSize: 14,
color: Color(0xFF1E293B),
),
),
  const SizedBox(height: 2),
Text(
_formatDate(expense.date),
style: const TextStyle(
fontSize: 11,
color: Color(0xFF94A3B8),
),
),
],
),
),
Container(
padding: const EdgeInsets.symmetric(
horizontal: 10,
vertical: 4,
),
decoration: BoxDecoration(
color: const Color(0xFFFEE2E2),
borderRadius:
BorderRadius.circular(10),
),
child: Text(
'-${expense.amount.toStringAsFixed(2)} ETB',
style: const TextStyle(
color: Color(0xFFEF4444),
fontWeight: FontWeight.w700,
fontSize: 12,
),
),
),
const SizedBox(width: 4),
IconButton(
icon: const Icon(
Icons.delete_outline_rounded,
color: Color(0xFF94A3B8),
size: 19,
),
onPressed: () {
ref
.read(
expensesProvider.notifier)
.deleteExpense(expense.id);
},
),
],
),
),
),
),
);
},
);
},
),
],
),
),
),
Container(
  padding:
const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
decoration: BoxDecoration(
color: Colors.white,
border: Border(
top: BorderSide(color: Colors.grey.shade100),
),
),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.home_rounded,
                          color: Color(0xFF3A67F6), size: 26),
                      tooltip: 'Home',
                      onPressed: () => ref
                          .read(selectedCategoryProvider.notifier)
                          .select(null),
                    ),
                    IconButton(
                      icon: const Icon(Icons.add_circle_outline_rounded,
                          color: Color(0xFF64748B), size: 25),
                      tooltip: 'Add Expense',
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AddEditExpenseScreen(),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.pie_chart_outline_rounded,
                          color: Color(0xFF64748B), size: 25),
                      tooltip: 'Spending Summary',
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (_) => Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Category Breakdown (ETB)',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                ...ExpenseCategory.values.map((cat) {
                                  final sum = allExpenses
                                      .where((e) => e.category == cat)
                                      .fold(0.0, (s, e) => s + e.amount);
                                  return ListTile(
                                    leading: Icon(cat.icon, color: cat.color),
                                    title: Text(cat.label),
                                    trailing: Text(
                                      '${sum.toStringAsFixed(2)} ETB',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  );
                                }),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.grid_view_rounded,
                          color: Color(0xFF64748B), size: 24),
                      tooltip: 'Filter Categories',
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(24),
                            ),
                          ),
                          builder: (ctx) => Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Filter by Category',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    ActionChip(
                                      label: const Text('All Categories'),
                                      onPressed: () {
                                        ref
                                            .read(selectedCategoryProvider
                                                .notifier)
                                            .select(null);
                                        Navigator.pop(ctx);
                                      },
                                    ),
                                    ...ExpenseCategory.values.map((cat) {
                                      return ActionChip(
                                        avatar: Icon(cat.icon,
                                            color: cat.color, size: 18),
                                        label: Text(cat.label),
                                        onPressed: () {
                                          ref
                                              .read(selectedCategoryProvider
                                                  .notifier)
                                              .select(cat);
                                          Navigator.pop(ctx);
                                        },
                                      );
                                    }),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),

),
],
),
),
),
);
}
}


