import 'package:flutter/material.dart';
import 'package:lab1/screens/details.dart';

import '../models/exam_model.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    String _formatDate(DateTime dt) {
      final day = dt.day.toString().padLeft(2, '0');
      final month = dt.month.toString().padLeft(2, '0');
      return '$day.$month.${dt.year}';
    }

    String _formatTime(DateTime dt) {
      final hour = dt.hour.toString().padLeft(2, '0');
      final minute = dt.minute.toString().padLeft(2, '0');
      return '$hour:$minute';
    }

    final bool isPassed = exam.date.isAfter(DateTime.now());
    final Color borderColor = isPassed ? Colors.greenAccent.shade700 : Colors.redAccent.shade700;
    final Color tintColor = isPassed ? Colors.green.shade50 : Colors.red.shade50;

    return GestureDetector (
      onTap : () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder : (context) => DetailsPage(exam: exam)
          )
        );
      },
      child : Card (
          color: tintColor,
          shape : RoundedRectangleBorder(
            side : BorderSide(color : borderColor, width : 3),
            borderRadius : BorderRadius.circular(10)
          ),
          child : Padding (
            padding : EdgeInsets.all(10),
            child : Column(
              children: [
                Text(
                    exam.nameSubject,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    )
                ),
                const SizedBox(height: 8),
                Row (
                  children: [
                    Icon(Icons.calendar_today, size: 16),
                    const SizedBox(width: 6),
                    Text(_formatDate(exam.date)),
                    const SizedBox(width: 10),
                    Icon(Icons.access_time, size: 16),
                    const SizedBox(width: 4),
                    Text(_formatTime(exam.date))
                  ],
                ),
                Divider(),
                Row (
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.room, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text (
                          exam.rooms.join(", ")
                        )
                    )
                  ],
                )
              ],
            ),
          ),
        )
    );
  }
}
