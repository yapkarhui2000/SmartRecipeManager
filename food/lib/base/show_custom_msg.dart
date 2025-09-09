import 'package:flutter/material.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

void showCustomMsg(String message,{bool isError = true,String title= "Error"}){
  Get.snackbar(title, message,
  titleText: Bigtext(text: title +"",color:Colors.white,),
  messageText: Text(message + "",style: TextStyle(color: Colors.white,),
  ),
  colorText: Colors.white,
  snackPosition: SnackPosition.TOP,
  backgroundColor: Colors.redAccent
  );
}