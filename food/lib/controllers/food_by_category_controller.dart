
import 'package:food/data/respository/food_by_category_repo.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';


class FoodByCategoryController extends GetxController {
  final FoodByCategoryRepo foodByCategoryRepo;

  FoodByCategoryController({required this.foodByCategoryRepo});
  

  var categoriedMeal = <ProductModel>[].obs;


  var isLoaded = false.obs;

  Future<void> getMealsByCategory(String categoryName) async {
  isLoaded.value = false;
  categoriedMeal.clear();

  try {
    Response response = await foodByCategoryRepo.getMealsByCategory(categoryName);

    if (response.statusCode == 200) {
      var jsonData = response.body;

      // ✅ Check if it's a list before mapping
      if (jsonData['meals'] is List) {
        categoriedMeal.value = List<ProductModel>.from(
          jsonData['meals'].map((meal) => ProductModel.fromJson(meal)),
        );
      } else {
        print("⚠️ Received: ${jsonData['meals']}");
      }

      isLoaded.value = true;
    } else {
      print("❌ Failed with status: ${response.statusText}");
    }
  } catch (e) {
    print("❌ Error parsing meals: $e");
    isLoaded.value = true;
  }
}

}
