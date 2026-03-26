import 'package:flutter/material.dart';
import '../core/colors.dart';

class StatsRow extends StatelessWidget {
  const StatsRow({super.key});

  @override
  Widget build(BuildContext context) {

    final stats = [
      {'label':'Revenue','value':'\$48K','icon':Icons.attach_money_rounded,'trend':'+12%','up':true},
      {'label':'Users','value':'3,841','icon':Icons.people_alt_rounded,'trend':'+8%','up':true},
      {'label':'Orders','value':'1,290','icon':Icons.shopping_bag_rounded,'trend':'-3%','up':false},
      {'label':'Rating','value':'4.9★','icon':Icons.star_rounded,'trend':'+0.2','up':true},
    ];

    return Row(
      children: stats.asMap().entries.map((e) {

        final s = e.value;
        final up = s['up'] as bool;

        return Expanded(
          child: Container(

            margin: EdgeInsets.only(
              right: e.key < stats.length-1 ? 10 : 0,
            ),

            padding: const EdgeInsets.symmetric(
              vertical:13,
              horizontal:10,
            ),

            decoration: BoxDecoration(
              color:C.card,
              borderRadius:BorderRadius.circular(18),
              boxShadow:[
                BoxShadow(
                  color:C.purple.withOpacity(0.09),
                  blurRadius:12,
                  offset:Offset(0,4),
                )
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [

                Icon(
                  s['icon'] as IconData,
                  color:C.purple,
                  size:17,
                ),

                const SizedBox(height:7),

                Text(
                  s['value'] as String,
                  style:const TextStyle(
                    color:C.textDark,
                    fontWeight:FontWeight.bold,
                    fontSize:14,
                  ),
                ),

                const SizedBox(height:2),

                Text(
                  s['trend'] as String,
                  style:TextStyle(
                    fontSize:10,
                    fontWeight:FontWeight.w700,
                    color: up ? C.green : C.amber,
                  ),
                ),

              ],
            ),
          ),
        );

      }).toList(),
    );
  }
}