

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:food/base/custom_loader.dart';
import 'package:food/base/show_custom_msg.dart';
import 'package:food/controllers/auth_controller.dart';
import 'package:food/models/signup_model.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_text_field.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class SignupPage extends StatelessWidget {
  const SignupPage({super.key});

  @override
  Widget build(BuildContext context) {
    var emailController = TextEditingController();
    var usernameController = TextEditingController();
    var passwordController = TextEditingController();
    var signup_Images =[
      "t.png",
      "f.png",
      "g.png"
    ];
      void _registration(AuthController authController){
      String name = usernameController.text.trim();
      String password = passwordController.text.trim();
      String email = emailController.text.trim();

      if(name.isEmpty){
        showCustomMsg("Name cannot be empty",title: "Name");
      }else if (email.isEmpty){
        showCustomMsg("Email cannot be empty",title: "Email");
      }else if (!GetUtils.isEmail(email)){
        showCustomMsg("Email is invalid",title: "Valid Email");
      }else if (password.isEmpty){
        showCustomMsg("Password cannot be empty",title: "Password");
      }else if (password.length<6){
        showCustomMsg("Password cannot be less than 6",title: "Password");
      }else{
        SignupModel signupModel = SignupModel(name: name, email: email, password: password);
        authController.registration(signupModel).then((status){
          if(status.isSuccess){
            showCustomMsg("Successfully created account",title: "Successful"); 
          }else{
            showCustomMsg(status.message);
          }
        });
      }
    }

    return Scaffold(
      body: GetBuilder<AuthController>(builder: (_authController){
       return !_authController.isLoading?SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: Dimensions.height15*4,),
              Container(
                child: Center(
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 80,
                    backgroundImage: AssetImage("assets/images/cooking2.png"),
                  ),
                ),
              ),
              AppTextField(hintText: "Username", icon: Icons.person, textEditingController: usernameController),
              SizedBox(height: Dimensions.height20,),
              AppTextField(hintText: "Password", icon:Icons.password , textEditingController: passwordController,isObscure: false,),
              SizedBox(height: Dimensions.height20,),
              AppTextField(hintText: "Email", icon: Icons.email, textEditingController: emailController),
              SizedBox(height: Dimensions.height20,),
              GestureDetector(
                onTap: (){
                  _registration(_authController);
                  Get.toNamed(RoutesHelper.getSignInPage());
                },
                child: Container(
                  width: Dimensions.screenWidth/2,
                  height: Dimensions.screenHeight/13,
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radius30),color: const Color.fromARGB(255, 235, 200, 242)),
                  child: Center(child: Bigtext(text: "Sign Up",size: Dimensions.fontSize20*1.5,color: Colors.white60,)),
                ),
              ),
              SizedBox(height: Dimensions.height10,),
              RichText(
                text: TextSpan(
                  recognizer:TapGestureRecognizer()..onTap=()=>Get.back(),
                  text: "Have an account already?",
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: Dimensions.fontSize20
                  )
              )),
              SizedBox(height: Dimensions.height20*2,),
              RichText(
                text: TextSpan(
                  text: "Use one of the following methods",
                  style: TextStyle(
                    color: const Color.fromARGB(255, 179, 178, 178),
                    fontSize: Dimensions.fontSize14
                  )
              )),
              Wrap(
                children: List.generate(3, (index)=>Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    radius: Dimensions.radius30,
                    backgroundImage: AssetImage("assets/images/"+signup_Images[index]),
                  ),
                )),
              )
            ],
          ),
        ):CustomLoader();
      }),
      );
  }
}