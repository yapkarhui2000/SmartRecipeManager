
import 'package:food/data/respository/food_category_repo.dart';
import 'package:food/models/food_category_model.dart';
import 'package:get/get.dart';


class FoodCategoryController extends GetxController {
  final FoodCategoryRepo foodCategoryRepo;

  FoodCategoryController({required this.foodCategoryRepo});
  
  var categoryList = <FoodCategoryModel>[].obs;
  var isLoaded = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAllCategories(); 
  }

  Future<void> fetchAllCategories() async {
    Response response = await foodCategoryRepo.getCategoryType(); 
    if (response.statusCode == 200) {
      var jsonData = response.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('categories')) {
        categoryList.value = FoodCategoryModel.fromJsonList(jsonData['categories']);
        isLoaded.value = true;
      } else {
        print("No categories found in API response");
      }
    } else {
      print("Failed to fetch categories: ${response.statusText}");
    }
  }
}
