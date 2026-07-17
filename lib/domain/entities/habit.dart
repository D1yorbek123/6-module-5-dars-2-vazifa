// Domain qatlamidagi asosiy biznes obyekti.
// Tashqi texnologiyalarga (SharedPreferences, JSON) bog'liq emas.
class Habit {
  final String id;
  final String title;

  // Odat bajarilgan kunlar. Sana "yyyy-MM-dd" ko'rinishida saqlanadi.
  final List<String> completedDates;

  const Habit({
    required this.id,
    required this.title,
    this.completedDates = const [],
  });

  bool isCompletedOn(String date) => completedDates.contains(date);

  // Bugundan orqaga qarab ketma-ket bajarilgan kunlar soni (streak).
  int get streak {
    final done = completedDates.toSet();
    var day = DateTime.now();

    // Agar bugun hali belgilanmagan bo'lsa, kechadan boshlab sanaymiz.
    if (!done.contains(_format(day))) {
      day = day.subtract(const Duration(days: 1));
    }

    var count = 0;
    while (done.contains(_format(day))) {
      count++;
      day = day.subtract(const Duration(days: 1));
    }
    return count;
  }

  Habit copyWith({String? title, List<String>? completedDates}) {
    return Habit(
      id: id,
      title: title ?? this.title,
      completedDates: completedDates ?? this.completedDates,
    );
  }

  static String _format(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-'
      '${d.day.toString().padLeft(2, '0')}';
}
