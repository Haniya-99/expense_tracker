import 'dart:math';
import 'package:flutter/material.dart';
import '../../models/expense.dart';

class BudgetRingWidget extends StatelessWidget {
  final List<Expense> expenses;
  final double budget;

  const BudgetRingWidget({
    super.key,
    required this.expenses,
    this.budget = 10000.0,
  });

  @override
  Widget build(BuildContext context) {
    final totalSpent = expenses.fold(0.0, (sum, e) => sum + e.amount);

    return SizedBox(
      width: 96,
      height: 96,
      child: CustomPaint(
        painter: _MultiSegmentRingPainter(
          expenses: expenses,
          budget: budget,
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${totalSpent.toStringAsFixed(0)} ETB',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 13,
                  color: Color(0xFF1E293B),
                ),
              ),
              Text(
                '/ ${budget.toInt()}',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF94A3B8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MultiSegmentRingPainter extends CustomPainter {
  final List<Expense> expenses;
  final double budget;

  _MultiSegmentRingPainter({
    required this.expenses,
    required this.budget,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 10.0;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;
    final rect = Rect.fromCircle(center: center, radius: radius);

    final bgPaint = Paint()
      ..color = const Color(0xFFEEF2F6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, bgPaint);

    if (expenses.isEmpty || budget <= 0) return;

    final Map<ExpenseCategory, double> totals = {};
    for (final e in expenses) {
      totals[e.category] = (totals[e.category] ?? 0) + e.amount;
    }

    double startAngle = -pi / 2;
    for (final entry in totals.entries) {
      final sweepFraction = (entry.value / budget).clamp(0.0, 1.0);
      final sweepAngle = 2 * pi * sweepFraction;
      if (sweepAngle <= 0.02) continue;

      final segmentPaint = Paint()
        ..color = entry.key.color
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = strokeWidth;

      canvas.drawArc(
        rect,
        startAngle,
        sweepAngle - 0.06,
        false,
        segmentPaint,
      );
      startAngle += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(covariant _MultiSegmentRingPainter oldDelegate) => true;
}
