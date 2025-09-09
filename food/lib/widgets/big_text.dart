


import 'package:flutter/material.dart';
import 'package:food/utils/dimension.dart';


class Bigtext extends StatelessWidget {
  Color? color;
  final String text;
  double size;
  TextOverflow overflow;
    Bigtext({super.key, this.color = const Color.fromARGB(255, 0, 0, 0), 
    required this.text,
    this.size =0,
    this.overflow = TextOverflow.ellipsis
    });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      maxLines: 1,
      overflow: overflow,
      style: TextStyle(
        fontFamily: 'Roboto',
        color: color,
        fontWeight: FontWeight.w400,
        fontSize: size==0?Dimensions.fontSize20:size,
      ),
    );
  }
}
