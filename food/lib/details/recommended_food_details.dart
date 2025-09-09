import 'package:flutter/material.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/controllers/meal_detail_controller.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/models/ingredient_model.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_column.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/big_text.dart';
import 'package:food/widgets/expandable_text.dart';
import 'package:get/get.dart';

// ignore: must_be_immutable
class RecommendedFoodDetails extends StatefulWidget {
  String pageID;
  final String page;
  RecommendedFoodDetails({required this.pageID,required this.page, super.key});

  @override
  State<RecommendedFoodDetails> createState() => _RecommendedFoodDetailsState();
}

class _RecommendedFoodDetailsState extends State<RecommendedFoodDetails> {
  PageController pageController = PageController();
  late MealDetailController mealDetailController;
  List<Ingredient> _scaledIngredients = [];

 @override
void initState() {
  super.initState();

  int idMeal = int.tryParse(widget.pageID.toString()) ?? -1;

  var recommendedController = Get.find<RecommendedProductController>();

  var productList = recommendedController.recommendedMealList.where(
    (meal) => meal.idMeal.toString() == idMeal.toString(),
  ).toList();

  if (productList.isEmpty) {
    return;
  }

  var product = productList.first;

  // Initialize the MealDetailController
  mealDetailController = Get.put(MealDetailController(mealDetailRepo: Get.find()));
  mealDetailController.getMealDetails(product.idMeal);

  // Initialize food history
  final foodHistoryController = Get.find<FoodHistoryController>();
  final popularProductController = Get.find<PopularProductController>();
  popularProductController.initFood(product, foodHistoryController);



}


  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int pageIndex = int.tryParse(widget.pageID) ?? 0; 
  var productList = Get.find<RecommendedProductController>().recommendedMealList.where(
  (meal) {
    return meal.idMeal.toString().trim() == pageIndex.toString().trim();
      }).toList();

      if (productList.isEmpty) {
        return Center(child: Text("No product found")); // Handle gracefully
      }
      var product = productList.first;


    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // Background Image
          Positioned(
            left: 0,
            right: 0,
            child: Container(
              width: double.maxFinite,
              height: Dimensions.popularFoodImgSize,
              decoration: BoxDecoration(
                image: DecorationImage(
                  fit: BoxFit.cover,
                  image: NetworkImage(product.strMealThumb),
                ),
              ),
            ),
          ),

          // Top Icons (Back, Edit)
          Positioned(
            top: Dimensions.height45*1.1,
            left: Dimensions.width20,
            right: Dimensions.width20,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                     if(widget.page == "favouritePage"){
                    Get.toNamed(RoutesHelper.getFavouritePage());
                   }else{
                    Get.back();
                   }
                  },
                  child: AppIcon(icon: Icons.arrow_back_ios),
                ),
                GestureDetector(
                  onTap: (){
                    Get.toNamed(RoutesHelper.getHomePage());
                  },
                  child: AppIcon(icon: Icons.home)),
                 GetBuilder<PopularProductController>(builder: (controller){
                return GestureDetector(
                  onTap: (){
                     if(controller.totalItems>=1)
                    Get.toNamed(RoutesHelper.getFavouritePage());
                  },
                  child: Stack(
                    children: [
                      AppIcon(icon: Icons.star),
                      controller.totalItems>=1?
                      Positioned(
                  
                        right: 0,
                        top: 0,
                        child: AppIcon(icon: Icons.circle,size:Dimensions.iconSize16,iconColour: Colors.transparent,backgroundColour: const Color.fromARGB(248, 252, 83, 71),))
                      :Container(),
                        Get.find<PopularProductController>().totalItems>=1?
                      Positioned(
                        right: Dimensions.height4,
                        top: 0,
                        child: Bigtext(text: Get.find<PopularProductController>().totalItems.toString(),size:Dimensions.fontSize7,color: Colors.white, ))
                      :Container()
                    ],
                  ),
                );
               })
              ],
            ),
          ),

          // Page Content (Meal Details)
          Positioned(
            top: Dimensions.popularFoodImgSize - 20,
            right: 0,
            left: 0,
            bottom: 0,
            child: Container(
              padding: EdgeInsets.only(
                left: Dimensions.width20,
                right: Dimensions.width20,
                top: Dimensions.height20,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(Dimensions.radius20),
                  topLeft: Radius.circular(Dimensions.radius20),
                ),
                color: Colors.white,
              ),
              child: Obx(() {
                var mealDetail = mealDetailController.mealDetails.value;
                if (mealDetail == null) {
                  return Center(child: CircularProgressIndicator()); 
                }

                return PageView(
                  controller: pageController,
                  children: [
                    // Introduction Page
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppColumn(text: product.strMeal),
                          SizedBox(height: Dimensions.height20),
                          Bigtext(text: "Introduction", size: Dimensions.fontSize20),
                          SizedBox(height: Dimensions.height20),
                          ExpandableText(text: mealDetail.strInstructions ),
                        ],
                      ),
                    ),

                    // Ingredients Page
                 SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Bigtext(text: "Ingredients", size: Dimensions.fontSize26),
                            ...mealDetail
                                .scaledIngredients(Get.find<PopularProductController>().historyFood)
                                .map((ingredient) {
                              return Padding(
                                padding: EdgeInsets.only(bottom: Dimensions.height10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      ingredient.name,
                                      style: TextStyle(
                                        fontSize: Dimensions.fontSize14,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      ingredient.formattedAmountWithUnit,
                                      style: TextStyle(
                                        fontSize: Dimensions.fontSize14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ],
                        ),
                      ),
                    // Instruction Page
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Bigtext(text: "Instruction", size: Dimensions.fontSize26),
                          SizedBox(height: Dimensions.height20),
                          ...(mealDetail.strInstructions != null
                                  ? mealDetail.strInstructions.split("\n")
                                  : ["No instructions available"])
                              .map(
                                (instruction) => Padding(
                                  padding: EdgeInsets.only(bottom: Dimensions.height10),
                                  child: Text(
                                    instruction,
                                    style: TextStyle(fontSize: Dimensions.fontSize14),
                                  ),
                                ),
                              ),
                        ],
                      ),
                    ),


                  ],
                );
              }),
            ),
          ),
        ],
      ),

      // Bottom Navigation Bar
      bottomNavigationBar: GetBuilder<PopularProductController>(builder: (controller){
        return  Container(
        height: Dimensions.height120,
        padding: EdgeInsets.only(
          top: Dimensions.height20,
          bottom: Dimensions.height20,
          left: Dimensions.width20,
          right: Dimensions.width20,
        ),
        decoration: BoxDecoration(
          color: Colors.black12,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(Dimensions.radius20 * 2),
            topRight: Radius.circular(Dimensions.radius20 * 2),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                vertical: Dimensions.height20,
                horizontal: Dimensions.width20,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radius20),
                color: Colors.white,
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: (){
                      controller.setQuantity(false);
                      final displayedQuantity = controller.historyFood;
                      setState(() {
                        _scaledIngredients = product.scaledIngredients(displayedQuantity);
                      });
                    },
                    child:  Icon(Icons.remove,color:Colors.black),
                  ),
                  SizedBox(width: Dimensions.width10),
                    Bigtext(text: controller.historyFood.toString()),
                  AppIcon(icon: Icons.person,iconColour: Colors.black,backgroundColour: Colors.white10,size:Dimensions.iconSize24),
                  SizedBox(width: Dimensions.width10),
                  GestureDetector(
                    onTap: (){
                      controller.setQuantity(true);
                      final displayedQuantity = controller.historyFood;
                      setState(() {
                        _scaledIngredients = product.scaledIngredients(displayedQuantity);
                      });
                    },
                    child:  Icon(Icons.add,color:Colors.black),
                  )
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                vertical: Dimensions.height20,
                horizontal: Dimensions.width20,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(Dimensions.radius20),
                color: const Color.fromARGB(255, 118, 219, 212),
              ),
              child: Row(
                children: [
                  GestureDetector
                  (onTap: (){
                    controller.addItem(product);
                  },
                    child: Bigtext(text: "Add to Favourite",size: Dimensions.fontSize20, color: const Color.fromARGB(255, 90, 90, 90))),
                  SizedBox(width: Dimensions.width10),
                  Icon(Icons.star_border, color: Colors.yellow),
                ],
              ),
            ),
          ],
        ),
      );
      })
    );
  }
}
