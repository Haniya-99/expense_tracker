# Expense Tracker with Riverpod

An interactive Flutter expense tracking application built with Riverpod for reactive state management and a clean feature-first architecture. Users can add, edit, delete, and filter daily expenses in ETB by category while watching the running total, category cards, and multi-segment budget progress ring update automatically.

## Screenshots

| Expense List & Summary Dashboard | Add / Edit Expense Form |
| :---: | :---: |
| ![Expense List Screen](screenshots/expense_list.png) | ![Add Edit Expense Screen](screenshots/add_edit_expense.png) |

## Architecture & Folder Structure

```text
lib/
├── main.dart
└── features/
    └── expenses/
        ├── data/
        │   └── expense_repository.dart
        ├── models/
        │   └── expense.dart
        └── presentation/
            ├── providers/
            │   └── expense_providers.dart
            ├── screens/
            │   ├── add_edit_expense_screen.dart
            │   └── expense_list_screen.dart
            └── widgets/
                └── budget_ring_painter.dart
```

## Flutter & Riverpod Concepts Used
- **State Management:** `ProviderScope`, `Provider` (dependency injection & derived state), `AsyncNotifierProvider`, `NotifierProvider`, and `AsyncValue` (`.when()` for loading, error + retry, and data states).
- **Widget Integration:** `ConsumerWidget`, `ConsumerStatefulWidget`, `ref.watch` for reactive UI rebuilds, and `ref.read` for user actions.
- **Immutability & Architecture:** Feature-first folder structure, repository pattern with in-memory CRUD methods, and immutable `Expense` models using `copyWith`.
- **Flutter UI Widgets:** `ListView.builder`, `FilterChip`, `DropdownButtonFormField`, `Form` with validation, `showDatePicker`, `showModalBottomSheet`, and `CustomPainter`.
