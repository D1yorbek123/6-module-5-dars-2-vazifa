import '../../domain/entities/habit.dart';
import '../../domain/repositories/habit_repository.dart';
import '../datasources/habit_local_data_source.dart';
import '../models/habit_model.dart';

// Data va domain qatlamlarini bog'lovchi implementatsiya.
class HabitRepositoryImpl implements HabitRepository {
  final HabitLocalDataSource localDataSource;

  HabitRepositoryImpl(this.localDataSource);

  @override
  Future<List<Habit>> getHabits() {
    return localDataSource.getHabits();
  }

  @override
  Future<void> addHabit(Habit habit) async {
    final habits = await localDataSource.getHabits();
    habits.add(HabitModel.fromEntity(habit));
    await localDataSource.saveHabits(habits);
  }

  @override
  Future<void> updateHabit(Habit habit) async {
    final habits = await localDataSource.getHabits();
    final index = habits.indexWhere((h) => h.id == habit.id);
    if (index != -1) {
      habits[index] = HabitModel.fromEntity(habit);
      await localDataSource.saveHabits(habits);
    }
  }

  @override
  Future<void> deleteHabit(String id) async {
    final habits = await localDataSource.getHabits();
    habits.removeWhere((h) => h.id == id);
    await localDataSource.saveHabits(habits);
  }
}
