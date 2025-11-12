import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.isPast;
    final cardColor = isPast ? const Color(0xFFE9B3FB) : const Color(0xFFFFF1F1);
    final borderColor = isPast ? const Color(0xFF3B0270) : const Color(0xFF6F00FF);

    return Card(
      color: cardColor,
      elevation: 4,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor!, width: 2),
      ),
      child: InkWell(
        onTap: () {
          Navigator.pushNamed(
            context,
            '/exam-detail',
            arguments: exam,
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      exam.subjectName,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: isPast ? const Color(0xFF3B0270) : const Color(0xFF6F00FF),
                      ),
                    ),
                  ),
                  if (isPast)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF3B0270),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Положен',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  else
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6F00FF),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Следен',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today,
                    size: 18,
                    color: isPast ? const Color(0xFF3B0270) : const Color(0xFF6F00FF),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '${_formatDate(exam.dateTime)}',
                    style: TextStyle(
                      fontSize: 16,
                      color: isPast ? const Color(0xFF3B0270) : const Color(0xFF3B0270),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    size: 18,
                    color: isPast ? const Color(0xFF3B0270) : const Color(0xFF6F00FF),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _formatTime(exam.dateTime),
                    style: TextStyle(
                      fontSize: 16,
                      color: isPast ? const Color(0xFF3B0270) : const Color(0xFF3B0270),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.location_on,
                    size: 18,
                    color: isPast ? const Color(0xFF3B0270) : const Color(0xFF6F00FF),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      exam.rooms.join(', '),
                      style: TextStyle(
                        fontSize: 16,
                        color: isPast ? Colors.grey[700] : Colors.black87,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(DateTime dateTime) {
    final months = [
      'јануари',
      'февруари',
      'март',
      'април',
      'мај',
      'јуни',
      'јули',
      'август',
      'септември',
      'октомври',
      'ноември',
      'декември',
    ];
    return '${dateTime.day} ${months[dateTime.month - 1]} ${dateTime.year}';
  }

  String _formatTime(DateTime dateTime) {
    final hour = dateTime.hour.toString().padLeft(2, '0');
    final minute = dateTime.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }
}

