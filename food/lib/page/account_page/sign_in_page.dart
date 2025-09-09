
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:food/base/custom_loader.dart';
import 'package:food/base/show_custom_msg.dart';
import 'package:food/controllers/auth_controller.dart';
import 'package:food/page/account_page/sign_up_page.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_text_field.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class SigninPage extends StatelessWidget {
  const SigninPage({super.key});
  

  @override
  Widget build(BuildContext context) {
    var emailController = TextEditingController();
    var passwordController = TextEditingController();
     void _login(AuthController authController){

      String password = passwordController.text.trim();
      String email = emailController.text.trim();
       if (email.isEmpty){
        showCustomMsg("Email cannot be empty",title: "Email");
      }else if (!GetUtils.isEmail(email)){
        showCustomMsg("Email is invalid",title: "Invalid Email");
      }else if (password.isEmpty){
        showCustomMsg("Password cannot be empty",title: "Password");
      }else if (password.length<6){
        showCustomMsg("Password cannot be less than 6",title: "Invalid Password");
      }
      else{

        authController.login(email,password).then((status){
          if(status.isSuccess){
            Get.toNamed(RoutesHelper.getHomePage());
          }else{
            showCustomMsg(status.message);
          }
        });
      }
    }

    return Scaffold(
      body: GetBuilder<AuthController>(builder:(authController){
        return !authController.isLoading?SingleChildScrollView(
        physics: BouncingScrollPhysics(),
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
            //welcome section
            Container(
              margin: EdgeInsets.only(left: Dimensions.width20,),
              width: double.maxFinite,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome",
                  style: TextStyle(
                    fontSize: Dimensions.fontSize26*2,
                    fontWeight: FontWeight.bold,
                  ),)
                ],
              ),
              
            ),
             SizedBox(height: Dimensions.height20,),
            AppTextField(hintText: "Email", icon: Icons.person, textEditingController: emailController),
            SizedBox(height: Dimensions.height20,),
            AppTextField(hintText: "Password", icon:Icons.password , textEditingController: passwordController,isObscure: false,),
            SizedBox(height: Dimensions.height20,),
            Row(
              children: [
                Expanded(child: Container()),
                RichText(
                text: TextSpan(
                  text: "Sign into your account",
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: Dimensions.fontSize20
                  )
              )),
              SizedBox(width: Dimensions.width20*2,)
              ],
            ),
            SizedBox(height: Dimensions.height20*3,),
             GestureDetector(
              onTap: (){
                _login(authController);
              },
               child: Container(
                width: Dimensions.screenWidth/2,
                height: Dimensions.screenHeight/13,
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(Dimensions.radius30),color: const Color.fromARGB(255, 235, 200, 242)),
                child: Center(child: Bigtext(
                  text: "Sign In",
                  size: Dimensions.fontSize20*1.5,
                  color: Colors.white,)),
                           ),
             ),
            SizedBox(height: Dimensions.height20*2,),
            RichText(
              text: TextSpan(
                text: "Don\'t have an account? ",
                style: TextStyle(
                  color: const Color.fromARGB(255, 179, 178, 178),
                  fontSize: Dimensions.fontSize20
                ),
                children: [
                  TextSpan(
                  text: "Create",
                  recognizer: TapGestureRecognizer()..onTap=()=>Get.to(()=>SignupPage(),transition: Transition.fade),
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 179, 178, 178),
                    fontSize: Dimensions.fontSize20
                ),)
                ]
            )),
          ],
        ),
      ):CustomLoader();
      } ),
    );
  }
}