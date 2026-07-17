import 'package:flutter/material.dart';

import '../../domain/entities/habit.dart';

// Bitta odat qatori: belgilash tugmasi, nomi va streak.
class HabitTile extends StatelessWidget {
  final Habit habit;
  final bool isDone;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const HabitTile({
    super.key,
    required this.habit,
    required this.isDone,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.primary;

    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        onTap: onToggle,
        onLongPress: onDelete,
        leading: GestureDetector(
          onTap: onToggle,
          child: Icon(
            isDone ? Icons.check_circle : Icons.circle_outlined,
            color: isDone ? color : Colors.grey,
            size: 30,
          ),
        ),
        title: Text(
          habit.title,
          style: TextStyle(
            decoration: isDone ? TextDecoration.lineThrough : null,
            color: isDone ? Colors.grey : null,
          ),
        ),
        subtitle: Text(
          habit.streak > 0
              ? '🔥 ${habit.streak} kun ketma-ket'
              : 'Hali boshlanmagan',
        ),
        trailing: IconButton(
          icon: const Icon(Icons.delete_outline),
          color: Colors.grey,
          onPressed: onDelete,
        ),
      ),
    );
  }
}
