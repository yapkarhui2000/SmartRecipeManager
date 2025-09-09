import 'package:flutter/material.dart';
import 'package:food/controllers/food_by_category_controller.dart';
import 'package:food/details/meal_details.dart';
import 'package:food/details/search_meal_detail.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class AvailableMealList extends StatelessWidget {
  final String category;

  const AvailableMealList({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<FoodByCategoryController>();

    controller.isLoaded.value = false;
    controller.getMealsByCategory(category);

    return Scaffold(
      appBar: AppBar(
        title: Bigtext(text: "Available Meals in $category"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Obx(() {
        if (!controller.isLoaded.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.categoriedMeal.isEmpty) {
          return const Center(child: Text("No meals found."));
        }

        return ListView.builder(
          itemCount: controller.categoriedMeal.length,
          itemBuilder: (context, index) {
            var meal = controller.categoriedMeal[index];
            return ListTile(
              leading: Image.network(meal.strMealThumb, width: 50, height: 50),
              title: Bigtext(text: meal.strMeal),
              onTap: () {
                Get.to(()=>MealDetails(product: controller.categoriedMeal[index], page: 'category'));
              },
            );
          },
        );
      }),
    );
  }
}
