import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'data/datasources/habit_local_data_source.dart';
import 'data/repositories/habit_repository_impl.dart';
import 'presentation/pages/home_page.dart';
import 'presentation/providers/habit_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Dependency injection: qatlamlarni bir-biriga bog'laymiz.
    final dataSource = HabitLocalDataSource();
    final repository = HabitRepositoryImpl(dataSource);

    return ChangeNotifierProvider(
      create: (_) => HabitProvider(repository),
      child: MaterialApp(
        title: 'Habit Tracker',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorSchemeSeed: const Color(0xFF4C6FFF),
          useMaterial3: true,
        ),
        home: const HomePage(),
      ),
    );
  }
}
