import 'package:flutter/material.dart';
import 'package:food/base/custom_loader.dart';
import 'package:food/controllers/auth_controller.dart';
import 'package:food/controllers/user_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/account_widget.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    Get.find<UserController>().getUserInfo();
    return  Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.lightBlue,
        title: Bigtext(text: "Profile",size: Dimensions.fontSize26,color: Colors.white,
        ),
      ),
      body: GetBuilder<UserController>(builder: (userController){
        return userController.isLoading?Container(
        width: double.maxFinite,
        margin: EdgeInsets.only(top:Dimensions.height45),
        child: Column(
          children: [
            AppIcon(icon: Icons.person,
            backgroundColour: const Color.fromARGB(255, 111, 222, 202),
            iconColour: Colors.white,
            iconSize: Dimensions.height60*2,
            size: Dimensions.height15*10,
            ),
            SizedBox(height: Dimensions.height20),
            AccountWidgets(appIcon: AppIcon(icon: Icons.person,
            backgroundColour: const Color.fromARGB(255, 111, 222, 202),
            iconColour: Colors.white,
            iconSize: Dimensions.height10*5/2,
            size: Dimensions.height10*5,
            ), bigtext: Bigtext(text: userController.userModel.name)
            ),
             SizedBox(height: Dimensions.height20),
            AccountWidgets(appIcon: AppIcon(icon: Icons.email,
            backgroundColour: const Color.fromARGB(255, 111, 222, 202),
            iconColour: Colors.white,
            iconSize: Dimensions.height10*5/2,
            size: Dimensions.height10*5,
            ), bigtext: Bigtext(text: userController.userModel.email)
            ),
             SizedBox(height: Dimensions.height20),
            GestureDetector(
              onTap: (){
                Get.find<AuthController>().clearSharedData();
                Get.toNamed(RoutesHelper.getSignInPage());
              },
              child: AccountWidgets(appIcon: AppIcon(icon: Icons.logout,
              backgroundColour: Colors.red,
              iconColour: Colors.white,
              iconSize: Dimensions.height10*5/2,
              size: Dimensions.height10*5,
              ), bigtext: Bigtext(text: "Logout")
              ),
            ),
          ],
        ),
      ):CustomLoader();
      }),
    );
  }
}