

import 'package:food/data/respository/meal_search_repo.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';


class SearchMealController extends GetxController {
  final MealSearchRepo mealSearchRepo;

  SearchMealController({required this.mealSearchRepo});
  
  var mealDetails = <ProductModel>[].obs;

  var isLoaded = false.obs;
  

  Future<void> getMealDetails(String mealName) async {
     isLoaded.value = false;
     mealDetails.clear();

    Response response = await mealSearchRepo.searchMealDetails(mealName);

    if (response.statusCode == 200) {
      var jsonData = response.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('meals')) {
        List<dynamic>? meals =jsonData['meals'];
      if (meals != null && meals.isNotEmpty) {
        mealDetails.assignAll(meals.map((meal) => ProductModel.fromJson(meal)).toList());
        isLoaded.value = true;
      } else {
        print(" No meals found in API response");
      }
    } else {
      print("Failed to fetch meal details: ${response.statusText}");
      }
    }
  }
}