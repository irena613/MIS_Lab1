import '../models/exam.dart';

class ExamData {
  static const String studentIndex = '213145';

  static List<Exam> getExams() {
    final now = DateTime.now();
    final exams = [
      Exam(
        subjectName: 'Дискретна Математика',
        dateTime: DateTime(2021, 11, 17, 10, 0),
        rooms: ['215', '138'],
      ),
      Exam(
        subjectName: 'Структурно програмирање',
        dateTime: DateTime(2022, 11, 11, 14, 30),
        rooms: ['138'],
      ),
      Exam(
        subjectName: 'Бази на податоци',
        dateTime: DateTime(2025, 8, 13, 8, 0),
        rooms: ['200АБ', '200В'],
      ),
      Exam(
        subjectName: 'Веб програмирање',
        dateTime: DateTime(2024, 3, 18, 11, 0),
        rooms: ['200В', '117', '138'],
      ),
      Exam(
        subjectName: 'Оперативни системи',
        dateTime: DateTime(2023, 6, 13, 17, 0),
        rooms: ['117'],
      ),
      Exam(
        subjectName: 'Компјутерски Мрежи и Безбедност',
        dateTime: DateTime(2022, 1, 13, 10, 30),
        rooms: ['138', '215'],
      ),
      Exam(
        subjectName: 'Софтверско инженерство',
        dateTime: DateTime(2023, 6, 7, 8, 0),
        rooms: ['215', '200АБ', '200В'],
      ),
      Exam(
        subjectName: 'Администрација на системи',
        dateTime: DateTime(2023, 2, 10, 9, 30),
        rooms: ['200АБ'],
      ),
      Exam(
        subjectName: 'Алгоритми и податочни структури',
        dateTime: DateTime(2022, 12, 11, 12, 0),
        rooms: ['200В', '117'],
      ),
      Exam(
        subjectName: 'Дизајн на Интеракција Човек Компјутер',
        dateTime: DateTime(2026, 1, 24, 14, 0),
        rooms: ['117', '138', '215'],
      ),
      Exam(
        subjectName: 'Интегрирани системи',
        dateTime: DateTime(2026, 1, 16, 10, 0),
        rooms: ['138', '200АБ'],
      ),
      Exam(
        subjectName: 'Вовед во Наука на Податоци',
        dateTime: DateTime(2025, 11, 29, 11, 30),
        rooms: ['215', '138'],
      ),
      Exam(
        subjectName: 'Електронска и Мобилна Трговија',
        dateTime: DateTime(2026, 2, 18, 11, 30),
        rooms: ['215', '200В', '117', '138'],
      ),
    ];

    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));
    return exams;
  }
}

