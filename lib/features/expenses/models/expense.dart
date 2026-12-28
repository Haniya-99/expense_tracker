import 'package:flutter/material.dart';

enum ExpenseCategory {
  food('Food', Icons.restaurant, Color(0xFF10B981)),
  transport('Transport', Icons.directions_car, Color(0xFF3B82F6)),
  bills('Bills', Icons.receipt_long, Color(0xFFF59E0B)),
  shopping('Shopping', Icons.shopping_bag, Color(0xFF8B5CF6)),
  other('Other', Icons.category, Color(0xFF64748B));

  final String label;
  final IconData icon;
  final Color color;
  const ExpenseCategory(this.label, this.icon, this.color);
}

@immutable
class Expense {
  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;

  const Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
  });

  Expense copyWith({
    String? id,
    String? title,
    double? amount,
    ExpenseCategory? category,
    DateTime? date,
  }) {
    return Expense(
      id: id ?? this.id,
      title: title ?? this.title,
      amount: amount ?? this.amount,
      category: category ?? this.category,
      date: date ?? this.date,
    );
  }
}
