
import 'package:flutter/material.dart';

class AppIcon extends StatelessWidget {
  final IconData icon;
  final Color backgroundColour;
  final Color iconColour;
  final double size;
  final double iconSize;

   AppIcon({super.key,
   required this.icon,
   this.backgroundColour= const Color(0xFFfcf4e4) ,
   this.iconColour= const Color(0xFF756d54),
   this.size=40,
   this.iconSize =20
   });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size/2),
        color:backgroundColour,
      ),
      child:Icon(
        icon,
        color: iconColour,
        size: iconSize,
      )
    );
  }
}