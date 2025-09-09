import 'package:flutter/material.dart';
import 'package:food/controllers/search_meal_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/app_text_field.dart';
import 'package:get/get.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    var searchController = TextEditingController();
    final SearchMealController searchMealController = Get.put(SearchMealController(mealSearchRepo: Get.find()));

    return Scaffold(
      appBar: AppBar(
        title: const Text("Search"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Dimensions.width20, vertical: Dimensions.height20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              hintText: "Search",
              textEditingController: searchController,
              suffixIcon: GestureDetector(
                onTap: () {
                  String userInput = searchController.text.trim();
                  if (userInput.isNotEmpty) {
                    searchMealController.getMealDetails(userInput);
                  } else {
                    print("Search input is empty!");
                  }
                },
                child: AppIcon(
                  icon: Icons.search,
                  iconColour: Colors.blue,
                  backgroundColour: Colors.white,
                ),
              ),
            ),
             SizedBox(height: Dimensions.height20),
       Obx(() {
  // Check if the data is loaded and not empty
  if (searchMealController.isLoaded.value && searchMealController.mealDetails.isNotEmpty) {
    return Expanded(
      child: ListView.builder(
        physics: AlwaysScrollableScrollPhysics(), 
          itemCount: searchMealController.mealDetails.length,
          itemBuilder: (context, index) {
            var meal = searchMealController.mealDetails[index];
            return GestureDetector(
             onTap: () {
                  Get.toNamed(
                    RoutesHelper.getMealDetailsPage(), 
                    arguments: {
                      'product': meal,
                      'page': 'search',
                    },
                  );
                },
                      child: Column(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radius15),
                    child: Image(
                    image: NetworkImage(meal.strMealThumb),
                    width: Dimensions.width20 * 15,
                    height: Dimensions.height20 * 5,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: Dimensions.height10),
                Text(
                  meal.strMeal,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const Divider(),
              ],
            ),
          );
        },
      ),
    );
  } else {
    return const Center(
      child: Text("No search results yet."),
    );
  }
}),


          ]),
        ));
      }
    }
