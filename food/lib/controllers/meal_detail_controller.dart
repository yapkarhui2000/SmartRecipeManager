
import 'package:food/data/respository/meal_detail_repo.dart';
import 'package:food/models/ingredient_model.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';


class MealDetailController extends GetxController {
  final MealDetailRepo mealDetailRepo;

  MealDetailController({required this.mealDetailRepo});
  

  var mealDetails = Rxn<ProductModel>();
  var scaledIngredients = <Ingredient>[].obs;


  var isLoaded = false.obs;

  Future<void> getMealDetails(String mealID) async {
    Response response = await mealDetailRepo.getMealDetails(mealID);

    if (response.statusCode == 200) {
      var jsonData = response.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('meals')) {
        mealDetails.value = ProductModel.fromJson(jsonData['meals'][0]); 
        isLoaded.value = true; 
      } else {
        print(" No meals found in API response");
      }
    } else {
      print("Failed to fetch meal details: ${response.statusText}");
    }
  }
  void updateScaledIngredients(List<Ingredient> ingredients) {
  scaledIngredients.assignAll(ingredients);
}
}
