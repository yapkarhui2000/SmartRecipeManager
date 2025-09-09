import 'package:flutter/material.dart';
import 'package:food/utils/dimension.dart';



// ignore: must_be_immutable
class Smalltext extends StatelessWidget {
  Color? color;
  final String text;
  double size;
  double height;
    Smalltext({super.key, this.color = const Color.fromARGB(255, 95, 88, 88), 
    required this.text,
    this.size =0,
    this.height =1.2,
    });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontFamily: 'Roboto',
        color: color,
        fontSize: size==0?Dimensions.fontSize14:size,
        height: height
      ),
    );
  }
}
