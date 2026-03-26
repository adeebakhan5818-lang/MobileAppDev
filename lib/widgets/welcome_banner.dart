import 'package:flutter/material.dart';
import '../core/colors.dart';

class WelcomeBanner extends StatelessWidget {
  const WelcomeBanner({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(22,22,0,22),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [C.purpleDark, C.purple, C.accent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: C.purple.withOpacity(0.45),
            blurRadius: 28,
            offset: const Offset(0,10),
          )
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,

        children: [

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                const Text(
                  'Good Morning, Sara ✨',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    letterSpacing: 0.4,
                  ),
                ),

                const SizedBox(height:6),

                const Text(
                  'Welcome Back!',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                ),

                const SizedBox(height:14),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal:16,
                    vertical:9,
                  ),

                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white30),
                  ),

                  child: const Text(
                    'View Reports →',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                  ),
                ),

                const SizedBox(height:22),
              ],
            ),
          ),

          ClipRRect(
            borderRadius: const BorderRadius.only(
              topRight: Radius.circular(26),
              bottomRight: Radius.circular(26),
            ),

            child: Image.asset(
              'assets/images/ab.jpg',
              height:130,
              width:110,
              fit:BoxFit.cover,

              errorBuilder:(context,error,stackTrace){
                return Container(
                  width:100,
                  height:100,
                  margin:const EdgeInsets.only(right:10,bottom:10),

                  decoration:BoxDecoration(
                    shape:BoxShape.circle,
                    color:Colors.white.withOpacity(0.15),
                    border:Border.all(color:Colors.white30,width:1.5),
                  ),

                  child:const Icon(
                    Icons.face_retouching_natural_rounded,
                    color:Colors.white,
                    size:44,
                  ),
                );
              },
            ),
          )

        ],
      ),
    );
  }
}