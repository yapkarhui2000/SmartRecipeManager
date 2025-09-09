
import 'package:flutter/material.dart';
import 'package:food/utils/dimension.dart';

class AppTextField extends StatelessWidget {
  final TextEditingController textEditingController;
  final String hintText;
  final IconData? icon;
  final Widget? suffixIcon;
  bool isObscure;
   AppTextField({super.key
  ,required this.hintText
  , this.icon
  ,required this.textEditingController
  , this.isObscure=false,
    this.suffixIcon
  });

  @override
  Widget build(BuildContext context) {
    return  Container(
            margin: EdgeInsets.only(left: Dimensions.height20,right: Dimensions.height20),
            decoration: BoxDecoration(
              borderRadius:BorderRadius.circular(Dimensions.radius20) ,
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  spreadRadius: 7,
                  offset: Offset(1, 1),
                  color: Colors.grey.withOpacity(0.2),
                )
              ]
            ),
            child: TextField(
              obscureText: isObscure?true:false,
              controller: textEditingController,
              decoration: InputDecoration(
                hintText: hintText,
                prefixIcon: Icon(icon,color: const Color.fromARGB(255, 245, 225, 50),),
                suffixIcon: suffixIcon,
                focusedBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular(Dimensions.radius30),
                  borderSide: BorderSide(
                    width: 1.0,
                    color: Colors.white
                  ),
                  ),
                  enabledBorder: OutlineInputBorder(
                  borderRadius:BorderRadius.circular(Dimensions.radius30),
                  borderSide: BorderSide(
                    width: 1.0,
                    color: Colors.white
                  ), 
                  ),
                  border: OutlineInputBorder(
                  borderRadius:BorderRadius.circular(Dimensions.radius30),)
              ),
            ),
          );
  }
}