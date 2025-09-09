
import 'package:flutter/material.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/big_text.dart';
import 'package:food/widgets/small_text.dart';
import 'package:get/get.dart';


class FavouritePage extends StatelessWidget {
  const FavouritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack(
        children: [
          Positioned(
            top:Dimensions.height20*3,
            left: Dimensions.width20,
            right: Dimensions.width20,
          child:Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: (){
                  Get.back();
                },
                child: AppIcon(icon: Icons.arrow_back,iconColour: Colors.white,backgroundColour: Colors.lightBlue,)),
              GestureDetector
              (onTap: (){
                Get.toNamed(RoutesHelper.getHomePage());
              },
              child: AppIcon(icon: Icons.home_outlined,iconColour: Colors.white,backgroundColour: Colors.lightBlue,)),
            ],
          ) ,
          ),
          Positioned(
            top: Dimensions.height20*6,
            left: Dimensions.width40,
            right: Dimensions.width20,
            bottom: 0,
            child: Container(
              margin: EdgeInsets.only(top: Dimensions.height15),
              child: MediaQuery.removePadding(
                context: context,
                removeTop: true,
                child: GetBuilder<FoodHistoryController>(builder: (controller){
                  var _foodList = controller.getItems;
                  return ListView.builder(
                  itemCount: _foodList.length,
                  itemBuilder: (_,index){
                    return Container(
                      width: double.maxFinite,
                      height: Dimensions.height20*5,
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                                  var product = _foodList[index].product!;
                                  var popularController = Get.find<PopularProductController>();
                                  var recommendedController = Get.find<RecommendedProductController>();

                                  var popularIndex = popularController.mealList.indexWhere((meal) => meal.idMeal == product.idMeal);
                                  if (popularIndex >= 0) {
                                    Get.toNamed(RoutesHelper.getPopularFood(popularIndex.toString(), "favouritePage"));
                                    return;
                                  }

                                  var recommendedIndex = recommendedController.recommendedMealList.indexWhere((meal) => meal.idMeal == product.idMeal);
                                  if (recommendedIndex >= 0) {
                                    var recommendedMeal = recommendedController.recommendedMealList[recommendedIndex];
                                    Get.toNamed(RoutesHelper.getRecommendedFood(recommendedMeal.idMeal.toString(), "favouritePage"));
                                    return;
                                  }
                                  Get.toNamed(
                                    RoutesHelper.getMealDetailsPage(),
                                    arguments: {
                                      'product': product,
                                      'page': 'favouritePage',
                                    },
                                  );
                                },

                            child: Container(
                              width: Dimensions.height20*5,
                              height: Dimensions.height20*5,
                              margin: EdgeInsets.only(bottom: Dimensions.height10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(Dimensions.radius20),
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: NetworkImage(controller.getItems[index].strMealThumb),
                              ),
                            )),
                          ),
                          SizedBox(width: Dimensions.width10,),
                          Expanded(child: 
                          Container(
                            height: Dimensions.height20*5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                Bigtext(text: controller.getItems[index].strMeal),
                                Smalltext(text: ''),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Container(
                                        padding: EdgeInsets.symmetric(
                                          vertical: Dimensions.height10,
                                          horizontal: Dimensions.width10,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(Dimensions.radius20),
                                          color: Colors.white,
                                        ),
                                        child: Row(
                                          children: [
                                              GestureDetector(
                                              onTap: (){
                                                  controller.addItem(_foodList[index].product!, -1);
                                              },child:Icon(Icons.remove,color:Colors.black,size: Dimensions.iconSize16,)),
                                            SizedBox(width: Dimensions.width10),
                                            Bigtext(text: _foodList[index].quantity.toString()),//popularProduct.historyFood.toString()),
                                            AppIcon(icon: Icons.person,iconColour: Colors.black,backgroundColour: Colors.white10,size:Dimensions.iconSize16),
                                            SizedBox(width: Dimensions.width10),
                                            GestureDetector(
                                              onTap: (){
                                               controller.addItem(_foodList[index].product!, 1);
                                              },child:Icon(Icons.add,color:Colors.black,size: Dimensions.iconSize16,)),
                                          ],
                                        ),
                                      ),
                                  ],
                                )
                              ],
                            ),

                          )),
                        ],
                      ),
                    );
                });
                }),
              ),

          ))
        ],
      )
    );
  }
}