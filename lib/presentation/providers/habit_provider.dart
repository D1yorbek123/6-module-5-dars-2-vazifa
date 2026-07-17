import 'package:flutter/foundation.dart';

import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';

// UI va ma'lumotlar o'rtasidagi holatni boshqaruvchi provider.
class HabitProvider extends ChangeNotifier {
  final HabitRepository repository;

  HabitProvider(this.repository);

  List<Habit> _habits = [];
  bool _isLoading = false;

  List<Habit> get habits => _habits;
  bool get isLoading => _isLoading;

  String get _today {
    final d = DateTime.now();
    return '${d.year}-${d.month.toString().padLeft(2, '0')}-'
        '${d.day.toString().padLeft(2, '0')}';
  }

  // --- Progress statistikasi ---

  int get totalHabits => _habits.length;

  int get completedToday =>
      _habits.where((h) => h.isCompletedOn(_today)).length;

  // 0.0 dan 1.0 gacha bo'lgan bugungi progress.
  double get todayProgress =>
      _habits.isEmpty ? 0 : completedToday / _habits.length;

  bool isDoneToday(Habit habit) => habit.isCompletedOn(_today);

  // --- Amallar ---

  Future<void> loadHabits() async {
    _isLoading = true;
    notifyListeners();

    _habits = await repository.getHabits();

    _isLoading = false;
    notifyListeners();
  }

  Future<void> addHabit(String title) async {
    final habit = Habit(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title.trim(),
    );
    await repository.addHabit(habit);
    await loadHabits();
  }

  // Bugungi kunni belgilash / bekor qilish.
  Future<void> toggleToday(Habit habit) async {
    final dates = List<String>.from(habit.completedDates);
    if (dates.contains(_today)) {
      dates.remove(_today);
    } else {
      dates.add(_today);
    }
    await repository.updateHabit(habit.copyWith(completedDates: dates));
    await loadHabits();
  }

  Future<void> deleteHabit(String id) async {
    await repository.deleteHabit(id);
    await loadHabits();
  }
}
