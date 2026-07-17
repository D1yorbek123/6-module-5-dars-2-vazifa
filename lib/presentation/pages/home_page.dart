import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/habit_provider.dart';
import '../widgets/add_habit_dialog.dart';
import '../widgets/habit_tile.dart';
import '../widgets/progress_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    // Ekran ochilishi bilan saqlangan odatlarni yuklaymiz.
    final provider = context.read<HabitProvider>();
    Future.microtask(provider.loadHabits);
  }

  Future<void> _addHabit() async {
    final title = await showDialog<String>(
      context: context,
      builder: (_) => const AddHabitDialog(),
    );
    if (title != null && mounted) {
      await context.read<HabitProvider>().addHabit(title);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Odatlarim')),
      floatingActionButton: FloatingActionButton(
        onPressed: _addHabit,
        child: const Icon(Icons.add),
      ),
      body: Consumer<HabitProvider>(
        builder: (context, provider, _) {
          if (provider.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (provider.habits.isEmpty) {
            return const _EmptyView();
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ProgressCard(
                completed: provider.completedToday,
                total: provider.totalHabits,
                progress: provider.todayProgress,
              ),
              const SizedBox(height: 20),
              const Text(
                'Odatlar',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              for (final habit in provider.habits)
                HabitTile(
                  habit: habit,
                  isDone: provider.isDoneToday(habit),
                  onToggle: () => provider.toggleToday(habit),
                  onDelete: () => provider.deleteHabit(habit.id),
                ),
            ],
          );
        },
      ),
    );
  }
}

class _EmptyView extends StatelessWidget {
  const _EmptyView();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.checklist_rounded, size: 64, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          const Text(
            'Hozircha odat yo\'q',
            style: TextStyle(fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            'Pastdagi + tugmasi orqali qo\'shing',
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}
