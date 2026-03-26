import 'package:flutter/material.dart';
import '../core/colors.dart';

class BottomNav extends StatefulWidget {
  const BottomNav({super.key});

  @override
  State<BottomNav> createState() => _BottomNavState();
}

class _BottomNavState extends State<BottomNav> {

  int tab = 0;

  @override
  Widget build(BuildContext context) {

    final items = [
      {'icon': Icons.dashboard_rounded, 'label': 'Home'},
      {'icon': Icons.bar_chart_rounded, 'label': 'Analytics'},
      {'icon': Icons.notifications_rounded, 'label': 'Alerts'},
      {'icon': Icons.person_rounded, 'label': 'Profile'},
    ];

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),

      decoration: BoxDecoration(
        color: C.card,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: C.purple.withOpacity(0.15),
            blurRadius: 24,
            offset: const Offset(0, 8),
          )
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,

        children: List.generate(items.length, (i) {

          final selected = tab == i;

          return GestureDetector(
            onTap: () {
              setState(() {
                tab = i;
              });
            },

            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),

              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 8,
              ),

              decoration: BoxDecoration(
                color: selected ? C.purplePale : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),

              child: Row(
                children: [

                  Icon(
                    items[i]['icon'] as IconData,
                    color: selected ? C.purpleDark : C.textLight,
                    size: 20,
                  ),

                  if (selected) ...[
                    const SizedBox(width: 6),
                    Text(
                      items[i]['label'] as String,
                      style: const TextStyle(
                        color: C.purpleDark,
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                      ),
                    ),
                  ]
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}