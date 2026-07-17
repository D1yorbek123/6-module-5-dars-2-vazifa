import 'package:shared_preferences/shared_preferences.dart';

import '../models/habit_model.dart';

// SharedPreferences bilan bevosita ishlaydigan ma'lumot manbai.
// Odatlar ro'yxati List<String> ko'rinishida (har biri JSON) saqlanadi.
class HabitLocalDataSource {
  static const _habitsKey = 'habits';

  Future<List<HabitModel>> getHabits() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_habitsKey) ?? [];
    return rawList.map(HabitModel.fromRawJson).toList();
  }

  Future<void> saveHabits(List<HabitModel> habits) async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = habits.map((h) => h.toRawJson()).toList();
    await prefs.setStringList(_habitsKey, rawList);
  }
}
