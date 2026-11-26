import 'package:flutter/material.dart';

import '../models/exam_model.dart';

class DetailsPage extends StatelessWidget {
  final Exam exam;

  const DetailsPage({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    final Duration difference = exam.date.difference(DateTime.now());
    final days = difference.inDays.abs();
    final hours = (difference.inHours % 24).abs();
    final String text = difference.isNegative ? "Помина пред $days дена, $hours часа" : "$days дена, $hours часа";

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

    return Scaffold (
      appBar: AppBar(
        title : Text("Распоред за испити - 231226", style: TextStyle(fontSize: 25),),
        backgroundColor: borderColor,
      ),
      body: Padding (
        padding : EdgeInsets.all(12),
        child : Card (
          color: tintColor,
          shape : RoundedRectangleBorder(
            borderRadius : BorderRadiusGeometry.circular(10),
            side : BorderSide(color : borderColor, width : 3),
          ),
          child : Padding (
            padding : EdgeInsets.all(16),
            child : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Text(
                      exam.nameSubject,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                      )
                  ),
                ),

                const SizedBox(height: 12),
                Row (
                  children: [
                    Icon(Icons.calendar_today, size: 16),
                    const SizedBox(width: 6),
                    Text(_formatDate(exam.date)),
                    const SizedBox(width: 6),
                    Icon(Icons.access_time, size: 16),
                    const SizedBox(width: 6),
                    Text(_formatTime(exam.date))
                  ],
                ),
                Divider(),
                Row (
                  children: [
                    Icon(Icons.room, size: 16),
                    const SizedBox(width: 6),
                    Expanded(
                        child: Text (
                            exam.rooms.join(", ")
                        )
                    )
                  ],
                ),
                Divider(),
                Row (
                  children: [
                    Icon(difference.isNegative ? Icons.check_circle_outline : Icons.hourglass_bottom,
                    size: 22,),
                    const SizedBox(width: 8),
                    Text(
                      text,
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ],
                )

              ],
            ),
          ),
        )
      )
    );
  }
}
