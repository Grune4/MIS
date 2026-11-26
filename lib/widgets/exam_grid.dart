import 'package:flutter/material.dart';

import '../models/exam_model.dart';
import '../screens/details.dart';
import 'exam_card.dart';

class ExamGrid extends StatefulWidget {
  final List<Exam> exams;

  const ExamGrid({super.key, required this.exams});

  @override
  State<ExamGrid> createState() => _ExamGridState();
}

class _ExamGridState extends State<ExamGrid> {
  @override
  Widget build(BuildContext context) {
    return GridView.builder (
      gridDelegate : SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing : 4,
        crossAxisSpacing : 4,
        childAspectRatio : 200/244
      ),
      itemCount : widget.exams.length,
      physics : BouncingScrollPhysics(),
      itemBuilder : (context, index) {
        return ExamCard (exam: widget.exams[index]);
      }
    );
  }
}
