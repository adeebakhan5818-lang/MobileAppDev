import 'package:flutter/material.dart';
import '../core/colors.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key});

  @override
  Widget build(BuildContext context) {

    final actions = [
      {'label': 'Add Task', 'icon': Icons.add_task_rounded, 'color': C.purple},
      {'label': 'Schedule', 'icon': Icons.calendar_month_rounded, 'color': C.accent},
      {'label': 'Messages', 'icon': Icons.chat_bubble_rounded, 'color': Color(0xFFB39DDB)},
      {'label': 'Settings', 'icon': Icons.tune_rounded, 'color': Color(0xFF6B5B95)},
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: actions.map((a) {

        final color = a['color'] as Color;

        return Column(
          children: [

            Container(
              width: 56,
              height: 56,

              decoration: BoxDecoration(
                color: color.withOpacity(0.12),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: color.withOpacity(0.22),
                  width: 1.5,
                ),
              ),

              child: Icon(
                a['icon'] as IconData,
                color: color,
                size: 23,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              a['label'] as String,
              style: const TextStyle(
                color: C.textLight,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}