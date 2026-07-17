import 'dart:convert';

import '../../domain/entities/habit.dart';

// Data qatlamidagi model. Habit entity'sini kengaytiradi va
// JSON'ga o'girish / JSON'dan o'qish uchun mapping vazifasini bajaradi.
class HabitModel extends Habit {
  const HabitModel({
    required super.id,
    required super.title,
    super.completedDates,
  });

  factory HabitModel.fromEntity(Habit habit) {
    return HabitModel(
      id: habit.id,
      title: habit.title,
      completedDates: habit.completedDates,
    );
  }

  factory HabitModel.fromJson(Map<String, dynamic> json) {
    return HabitModel(
      id: json['id'] as String,
      title: json['title'] as String,
      completedDates: List<String>.from(json['completedDates'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'completedDates': completedDates,
    };
  }

  String toRawJson() => jsonEncode(toJson());

  factory HabitModel.fromRawJson(String source) =>
      HabitModel.fromJson(jsonDecode(source) as Map<String, dynamic>);
}
