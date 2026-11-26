import 'package:flutter/material.dart';

import '../models/exam_model.dart';
import '../widgets/exam_grid.dart';

class HomePage extends StatefulWidget {
  final String title;

  const HomePage({super.key, required this.title});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final List<Exam> exams = [
    Exam(
      nameSubject: 'Мобилни информациски системи',
      date: DateTime(2026, 12, 14, 9, 0),
      rooms: ['Лаб 215', 'Лаб 138'],
    ),
    Exam(
      nameSubject: 'Веб програмирање',
      date: DateTime(2026, 11, 20, 12, 0),
      rooms: ['Лаб 200в'],
    ),
    Exam(
      nameSubject: 'Бази на податоци',
      date: DateTime(2026, 12, 2, 15, 30),
      rooms: ['Лаб 13', 'Лаб 12'],
    ),
    Exam(
      nameSubject: 'Структурно програмирање',
      date: DateTime(2026, 11, 10, 10, 0),
      rooms: ['Лаб 117', 'Лаб 315'],
    ),
    Exam(
      nameSubject: 'Оперативни системи',
      date: DateTime(2026, 12, 21, 11, 0),
      rooms: ['Лаб 3'],
    ),
    Exam(
      nameSubject: 'Компјутерски мрежи и безбедност',
      date: DateTime(2026, 11, 27, 13, 0),
      rooms: ['Лаб 200аб'],
    ),
    Exam(
      nameSubject: 'Мобилни платформи и програмирање',
      date: DateTime(2026, 12, 8, 17, 0),
      rooms: ['Лаб 138'],
    ),
    Exam(
      nameSubject: 'Вештачка интелигенција',
      date: DateTime(2027, 1, 12, 9, 30),
      rooms: ['Лаб 215', 'Лаб 138', 'Лаб 2'],
    ),
    Exam(
      nameSubject: 'Математика 1',
      date: DateTime(2026, 11, 5, 8, 0),
      rooms: ['Лаб 13'],
    ),
    Exam(
      nameSubject: 'Објектно-ориентирано програмирање',
      date: DateTime(2026, 11, 26, 19, 0),
      rooms: ['Лаб 117'],
    ),
    Exam(
      nameSubject: 'Дизајн на интеракција човек-компјутер',
      date: DateTime(2027, 1, 25, 14, 0),
      rooms: ['Лаб 200в', 'Лаб 12'],
    ),
    Exam(
      nameSubject: 'Дистрибуирани системи',
      date: DateTime(2027, 2, 3, 10, 30),
      rooms: ['Лаб 315'],
    ),
  ]..sort((a, b) => a.date.compareTo(b.date));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.grey.shade400,
        title: Text(widget.title, style: TextStyle(fontSize: 25),),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ExamGrid(exams: exams),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Вкупно испити: ',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              Badge(
                backgroundColor: Colors.grey.shade400,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                label: Text(
                  '${exams.length}',
                  style: const TextStyle(
                    color: Colors.black,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
