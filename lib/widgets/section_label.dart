import 'package:flutter/material.dart';
import '../core/colors.dart';

class SectionLabel extends StatelessWidget {

  final String title;

  const SectionLabel(this.title,{super.key});

  @override
  Widget build(BuildContext context) {

    return Row(
      children: [

        Container(
          width: 4,
          height: 16,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [C.purpleDark, C.accent],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
            borderRadius: BorderRadius.circular(2),
          ),
        ),

        const SizedBox(width: 8),

        Text(
          title,
          style: const TextStyle(
            color: C.textDark,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}