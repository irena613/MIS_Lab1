import 'package:flutter/material.dart';
import 'screens/exams_list_screen.dart';
import 'screens/details_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6F00FF),
          primary: const Color(0xFF3B0270),
          secondary: const Color(0xFF6F00FF),
        ),
        useMaterial3: true,
      ),
      home: const ExamListScreen(),
      routes: {
        '/exam-detail': (context) => const ExamDetailScreen(),
      },
    );
  }
}
