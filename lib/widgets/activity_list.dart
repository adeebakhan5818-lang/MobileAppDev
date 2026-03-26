import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // 👈 kIsWeb ke liye
import '../core/colors.dart';

class ActivityList extends StatelessWidget {
  const ActivityList({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      {
        'title': 'New user registered ✅',
        'time': '2 min ago',
        'icon': Icons.person_add_rounded,
        'color': C.purple
      },
      {
        'title': 'Payment received 💰',
        'time': '18 min ago',
        'icon': Icons.payments_rounded,
        'color': C.green
      },
      {
        'title': 'Server alert triggered ⚠️',
        'time': '1 hr ago',
        'icon': Icons.warning_amber_rounded,
        'color': C.amber
      },
    ];

    return Container(
      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: C.purple.withOpacity(0.09),
            blurRadius: 12,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        children: items.asMap().entries.map((e) {
          final item = e.value;
          final isLast = e.key == items.length - 1;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: (item['color'] as Color).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(
                        item['icon'] as IconData,
                        color: item['color'] as Color,
                        size: 18,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] as String,
                            style: TextStyle(
                              color: C.textDark,
                              fontWeight: FontWeight.w600,
                              fontSize: 13,
                              fontFamily: kIsWeb ? 'Noto Color Emoji' : 'NotoEmoji', // 👈 Web+Mobile emoji support
                            ),
                          ),
                          Text(
                            item['time'] as String,
                            style: TextStyle(
                              color: C.textLight,
                              fontSize: 11,
                              fontFamily: kIsWeb ? 'Noto Color Emoji' : 'NotoEmoji', // 👈 same here
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: C.textLight,
                      size: 18,
                    ),
                  ],
                ),
              ),
              if (!isLast)
                const Divider(
                  height: 1,
                  indent: 66,
                  color: C.purplePale,
                ),
            ],
          );
        }).toList(),
      ),
    );
  }
}