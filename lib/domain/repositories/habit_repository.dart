import '../entities/habit.dart';

// Domain qatlamidagi abstrakt repository.
// Ma'lumot qayerdan olinishini (local/remote) yashiradi.
abstract class HabitRepository {
  Future<List<Habit>> getHabits();
  Future<void> addHabit(Habit habit);
  Future<void> updateHabit(Habit habit);
  Future<void> deleteHabit(String id);
}
