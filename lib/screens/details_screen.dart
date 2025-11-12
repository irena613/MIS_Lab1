import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final timeRemaining = _calculateTimeRemaining(exam.dateTime);

    return Scaffold(
      backgroundColor: const Color(0xFFFFF1F1),
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: const Color(0xFF3B0270),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Card(
                elevation: 4,
                color: const Color(0xFFFFF1F1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: const BorderSide(color: Color(0xFF6F00FF), width: 2),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        exam.subjectName,
                        style: const TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6F00FF),
                        ),
                      ),
                      const SizedBox(height: 24),
                      _buildDetailRow(
                        Icons.calendar_today,
                        'Датум',
                        _formatDate(exam.dateTime),
                      ),
                      const SizedBox(height: 16),
                      _buildDetailRow(
                        Icons.access_time,
                        'Време',
                        _formatTime(exam.dateTime),
                      ),
                      const SizedBox(height: 16),
                      _buildDetailRow(
                        Icons.location_on,
                        'Просторија',
                        exam.rooms.join(', '),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (exam.isFuture)
                Card(
                  elevation: 4,
                  color: const Color(0xFFE9B3FB),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFF6F00FF), width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(
                              Icons.timer,
                              color: Color(0xFF6F00FF),
                              size: 28,
                            ),
                            const SizedBox(width: 12),
                            const Text(
                              'Преостанато време',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3B0270),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          timeRemaining,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3B0270),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  elevation: 4,
                  color: const Color(0xFFE9B3FB),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: Color(0xFF3B0270), width: 2),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Color(0xFF3B0270),
                          size: 28,
                        ),
                        const SizedBox(width: 12),
                        const Text(
                          'Овој испит е положен',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3B0270),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDetailRow(IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          color: const Color(0xFF6F00FF),
          size: 24,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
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

  String _calculateTimeRemaining(DateTime examDateTime) {
    final now = DateTime.now();
    if (examDateTime.isBefore(now)) {
      return 'Испитот е поминат';
    }

    final difference = examDateTime.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    if (days > 0 && hours > 0) {
      return '$days ${_getDaysText(days)}, $hours ${_getHoursText(hours)}';
    } else if (days > 0) {
      return '$days ${_getDaysText(days)}';
    } else if (hours > 0) {
      return '$hours ${_getHoursText(hours)}';
    } else {
      final minutes = difference.inMinutes;
      return '$minutes ${_getMinutesText(minutes)}';
    }
  }

  String _getDaysText(int days) {
    if (days == 1) return 'ден';
    return 'дена';
  }

  String _getHoursText(int hours) {
    if (hours == 1) return 'час';
    return 'часа';
  }

  String _getMinutesText(int minutes) {
    if (minutes == 1) return 'минута';
    if (minutes < 10) return 'минути';
    return 'минути';
  }
}

