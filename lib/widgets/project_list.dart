import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // 👈 kIsWeb check ke liye
import '../core/colors.dart';

class ProjectList extends StatelessWidget {
  const ProjectList({super.key});

  @override
  Widget build(BuildContext context) {
    final projects = [
      {'name': 'Aurora App 📱', 'progress': 0.78, 'due': 'Mar 30'},
      {'name': 'Velvet Website 💻', 'progress': 0.45, 'due': 'Apr 12'},
      {'name': 'Nova Dashboard 📊', 'progress': 0.91, 'due': 'Mar 22'},
    ];

    return Column(
      children: projects.map((p) {
        final progress = p['progress'] as double;

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: C.card,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: C.purple.withOpacity(0.09),
                blurRadius: 12,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  const Icon(Icons.folder_rounded, color: C.purple, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      p['name'] as String,
                      style: TextStyle(
                        color: C.textDark,
                        fontWeight: FontWeight.w700,
                        fontSize: 14,
                        fontFamily: kIsWeb ? 'Noto Color Emoji' : 'NotoEmoji', // 👈 emoji support
                      ),
                    ),
                  ),
                  Text(
                    '${(progress * 100).toInt()}% ✅', // 👈 progress me emoji
                    style: TextStyle(
                      color: C.purple,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                      fontFamily: kIsWeb ? 'Noto Color Emoji' : 'NotoEmoji',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  backgroundColor: C.purplePale,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    progress > 0.8
                        ? C.green
                        : progress > 0.5
                        ? C.purple
                        : C.accent,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'Due ${p['due']} 📅', // 👈 due date emoji
                  style: TextStyle(
                    color: C.textLight,
                    fontSize: 11,
                    fontFamily: kIsWeb ? 'Noto Color Emoji' : 'NotoEmoji',
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}