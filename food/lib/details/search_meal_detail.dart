// ignore: must_be_immutable
import 'package:flutter/material.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/controllers/meal_detail_controller.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_column.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/big_text.dart';
import 'package:food/widgets/expandable_text.dart';
import 'package:get/get.dart';

class SearchMealDetail extends StatefulWidget {
  String pageID;
  final String page;

  SearchMealDetail({required this.pageID, required this.page, super.key});

  @override
  State<SearchMealDetail> createState() => _SearchMealDetail();
}

class _SearchMealDetail extends State<SearchMealDetail> {
  PageController pageController = PageController();
  late MealDetailController mealDetailController;

  @override
  void initState() {
    super.initState();
    mealDetailController = Get.put(MealDetailController(mealDetailRepo: Get.find()));
    mealDetailController.getMealDetails(widget.pageID);
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(() {
        var mealDetail = mealDetailController.mealDetails.value;

        if (mealDetail == null) {
          return const Center(child: CircularProgressIndicator());
        }

        return Stack(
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
                    image: NetworkImage(mealDetail.strMealThumb),
                  ),
                ),
              ),
            ),

            // Top Icons
            Positioned(
              top: Dimensions.height45 * 1.1,
              left: Dimensions.width20,
              right: Dimensions.width20,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: AppIcon(icon: Icons.arrow_back_ios),
                  ),
                  GestureDetector(
                    onTap: () => Get.toNamed(RoutesHelper.getHomePage()),
                    child: AppIcon(icon: Icons.home),
                  ),
                ],
              ),
            ),

            // Page Content
            Positioned(
              top: Dimensions.popularFoodImgSize - 20,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: Dimensions.width20,
                  vertical: Dimensions.height20,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topRight: Radius.circular(Dimensions.radius20),
                    topLeft: Radius.circular(Dimensions.radius20),
                  ),
                  color: Colors.white,
                ),
                child: PageView(
                  controller: pageController,
                  children: [
                    // Introduction Page
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppColumn(text: mealDetail.strMeal),
                          SizedBox(height: Dimensions.height20),
                          Bigtext(text: "Introduction", size: Dimensions.fontSize20),
                          SizedBox(height: Dimensions.height20),
                          ExpandableText(text: mealDetail.strInstructions),
                        ],
                      ),
                    ),

                    // Ingredients Page
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Bigtext(text: "Ingredients", size: Dimensions.fontSize26),
                          if (mealDetail.ingredients != null)
                            ...mealDetail.ingredients.map((ingredientMap) {
                              String ingredient = ingredientMap.name;
                              String measure = ingredientMap.measure;
                              return Padding(
                                padding: EdgeInsets.only(bottom: Dimensions.height10),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(ingredient, style: TextStyle(fontWeight: FontWeight.bold)),
                                    Text(measure, style: TextStyle(color: Colors.grey)),
                                  ],
                                ),
                              );
                            }).toList(),
                        ],
                      ),
                    ),

                    // Instructions Page
                    SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Bigtext(text: "Instruction", size: Dimensions.fontSize26),
                          SizedBox(height: Dimensions.height20),
                          ...(mealDetail.strInstructions != null
                              ? mealDetail.strInstructions.split("\n")
                              : ["No instructions available"]).map((line) => Padding(
                                    padding: EdgeInsets.only(bottom: Dimensions.height10),
                                    child: Text(line),
                                  )),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
