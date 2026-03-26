import 'package:flutter/material.dart';
import '../core/colors.dart';

class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 46,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: C.card,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: C.purple.withOpacity(0.10),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                )
              ],
            ),
            child: Row(
              children: [
                const Icon(Icons.search_rounded, color: C.textLight, size: 19),
                const SizedBox(width: 8),
                // ✅ Replaced emoji Text with placeholder icon
                Expanded(
                  child: Text(
                    'Search…',
                    style: const TextStyle(
                      color: C.textLight,
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      // Removed 'NotoEmoji' to avoid block
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Stack(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: C.card,
                borderRadius: BorderRadius.circular(13),
                boxShadow: [
                  BoxShadow(
                    color: C.purple.withOpacity(0.10),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  )
                ],
              ),
              child: const Icon(
                Icons.notifications_none_rounded,
                color: C.textLight,
                size: 20,
              ),
            ),
            Positioned(
              top: 9,
              right: 9,
              child: Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                  color: C.accent,
                  shape: BoxShape.circle,
                ),
              ),
            )
          ],
        ),
        const SizedBox(width: 10),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: C.purple.withOpacity(0.35),
                blurRadius: 10,
                offset: const Offset(0, 4),
              )
            ],
          ),
          child: ClipOval(
            child: Image.asset(
              'assets/images/cd.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [C.purpleDark, C.accent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: const Center(
                    // ✅ Replaced 'S' text emoji with normal text
                    child: Text(
                      'S',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        // Removed 'NotoEmoji' to prevent block
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        )
      ],
    );
  }
}