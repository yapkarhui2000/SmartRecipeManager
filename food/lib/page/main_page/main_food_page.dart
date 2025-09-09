import 'package:flutter/material.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/page/main_page/food_page_body.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

import '../../controllers/user_controller.dart';

class MainFoodPage extends StatefulWidget {
  const MainFoodPage({super.key});
  

  @override
  State<MainFoodPage> createState() => MainFoodPageState();
}

class MainFoodPageState extends State<MainFoodPage> {
  
  @override
void initState() {
  super.initState();
  _loadResources(); 
}
 Future<void>_loadResources() async {
    await Get.find<PopularProductController>().getMealsByCategory();
    await Get.find<RecommendedProductController>().getRecommendedCategory();
    await Get.find<UserController>().getUserInfo();
  }
  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(child: Column(
        children: [
          Container(
            child: GetBuilder<UserController>(builder: (controller){
              return Container(
              margin: EdgeInsets.only(top:Dimensions.height45, bottom:Dimensions.height20),
              padding: EdgeInsets.only(left:Dimensions.width20,right:Dimensions.width20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                 Column(
                    children: [
                      controller.isLoading
                          ? Bigtext(text: controller.userModel.name)
                          : CircularProgressIndicator(), 
                    ],
                  ),
                Center(
                  child: GestureDetector(
                    onTap: ()=>{
                     Get.toNamed(RoutesHelper.getSearchPage())
                    },
                    child: Container(
                      width: Dimensions.height45,
                      height: Dimensions.height45,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(Dimensions.radius15),
                        color: Colors.blue
                      ), 
                      child: Icon(Icons.search,color:Colors.white,size: Dimensions.iconSize24,),
                                    ),
                  ),
              ),
            ],
          ),
      );
            })
      ),SizedBox(height:Dimensions.height10,),
      Container(
        padding: EdgeInsets.only(left:Dimensions.height20,bottom: Dimensions.height10),
        alignment: Alignment.topLeft,
        child: 
        Bigtext(text: 'TrendingMeal',size: Dimensions.fontSize20,),),Expanded(child: SingleChildScrollView(
        child: FoodPageBody(),
      )),
    ],
    ), onRefresh: _loadResources);
  }
}