import 'package:flutter_test/flutter_test.dart';
import 'package:vazifa2/data/models/habit_model.dart';
import 'package:vazifa2/domain/entities/habit.dart';
import 'package:vazifa2/domain/repositories/habit_repository.dart';
import 'package:vazifa2/presentation/providers/habit_provider.dart';

String _fmt(DateTime d) =>
    '${d.year}-${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

// Testlar uchun xotirada ishlaydigan soxta repository.
class FakeRepository implements HabitRepository {
  final List<Habit> _items;
  FakeRepository(this._items);

  @override
  Future<void> addHabit(Habit habit) async => _items.add(habit);

  @override
  Future<void> deleteHabit(String id) async =>
      _items.removeWhere((h) => h.id == id);

  @override
  Future<List<Habit>> getHabits() async => List.of(_items);

  @override
  Future<void> updateHabit(Habit habit) async {
    final i = _items.indexWhere((h) => h.id == habit.id);
    if (i != -1) _items[i] = habit;
  }
}

void main() {
  final today = DateTime.now();
  final yesterday = today.subtract(const Duration(days: 1));
  final twoDaysAgo = today.subtract(const Duration(days: 2));

  group('Habit entity', () {
    test('ketma-ket kunlar streak sifatida sanaladi', () {
      final habit = Habit(
        id: '1',
        title: 'Kitob o\'qish',
        completedDates: [_fmt(today), _fmt(yesterday), _fmt(twoDaysAgo)],
      );
      expect(habit.streak, 3);
    });

    test('uzilgan kun streakni to\'xtatadi', () {
      final habit = Habit(
        id: '1',
        title: 'Sport',
        completedDates: [_fmt(today), _fmt(twoDaysAgo)],
      );
      expect(habit.streak, 1);
    });

    test('hech narsa belgilanmasa streak 0 bo\'ladi', () {
      const habit = Habit(id: '1', title: 'Suv ichish');
      expect(habit.streak, 0);
    });
  });

  group('HabitModel JSON', () {
    test('toJson / fromJson bir xil natija beradi', () {
      final model = HabitModel(
        id: '1',
        title: 'Meditatsiya',
        completedDates: [_fmt(today)],
      );
      final copy = HabitModel.fromRawJson(model.toRawJson());
      expect(copy.id, model.id);
      expect(copy.title, model.title);
      expect(copy.completedDates, model.completedDates);
    });
  });

  group('HabitProvider', () {
    test('bugungi progress to\'g\'ri hisoblanadi', () async {
      final provider = HabitProvider(FakeRepository([]));
      await provider.loadHabits();

      await provider.addHabit('A');
      await provider.addHabit('B');

      // Ikkitadan bittasini belgilaymiz -> 50%.
      await provider.toggleToday(provider.habits.first);

      expect(provider.totalHabits, 2);
      expect(provider.completedToday, 1);
      expect(provider.todayProgress, 0.5);
    });

    test('belgilashni bekor qilish progressni kamaytiradi', () async {
      final provider = HabitProvider(FakeRepository([]));
      await provider.addHabit('A');
      await provider.loadHabits();

      final habit = provider.habits.first;
      await provider.toggleToday(habit);
      expect(provider.completedToday, 1);

      await provider.toggleToday(provider.habits.first);
      expect(provider.completedToday, 0);
    });
  });
}
