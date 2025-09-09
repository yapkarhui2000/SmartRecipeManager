import 'package:flutter/material.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/big_text.dart';
import 'package:food/widgets/icon_widget.dart';
import 'package:food/widgets/small_text.dart';


class AppColumn extends StatelessWidget {
  final String text;
  const AppColumn({super.key,required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Bigtext(text:text,size: Dimensions.fontSize26),
                  SizedBox(height:Dimensions.height10),
                  Row(
                    children: [
                      Wrap(
                        children: List.generate(5, (index){return Icon(Icons.star,color: Colors.blue,size: 15,);}),
                      ),
                      SizedBox(width: Dimensions.width20,),
                      Smalltext(text: "4.5"),
                      SizedBox(width: Dimensions.width20,),
                      Smalltext(text: "100"),
                      SizedBox(width: Dimensions.width10,),
                      Smalltext(text: "comments"),
                    ],
                  ),
                  SizedBox(height:Dimensions.height20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconAndTextWidget(icon: Icons.circle_sharp, text:"easy", iconColor: Colors.green),
                          IconAndTextWidget(icon: Icons.access_time_rounded, text:"20mins", iconColor: Colors.orange)
                        ],
                      )
                ]);
  }
}