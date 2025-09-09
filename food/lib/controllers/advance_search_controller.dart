
import 'package:food/data/respository/advance_search_repo.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';


class AdvanceSearchController extends GetxController {
  final AdvanceSearchRepo advanceSearchRepo;

  AdvanceSearchController({required this.advanceSearchRepo});
  var isNutAllergic = false.obs;
  var isVegan = false.obs;
  var isSeafoodAllergic=false.obs;
  var isHalal = false.obs;

  var themealDetails = <ProductModel>[].obs;
  List<ProductModel> _originalMealList = []; 

  var isLoaded = false.obs;
  
  void applyFilters({
  bool nutAllergic = false,
  bool veganOnly = false,
  bool seafoodAllergic = false,
  bool halal = false
}) {
  var filtered = _originalMealList.toList();

  if (nutAllergic) {
    filtered = filtered.where((meal) {
      return meal.ingredients.every((ingredient) {
        final name = ingredient.name.toLowerCase();
        return !name.contains('nut') &&
               !name.contains('almond') &&
               !name.contains('cashew');
      });
    }).toList();
  }

  if (veganOnly) {
    filtered = filtered.where((meal) {
      return meal.strCategory?.toLowerCase() == "vegan";
    }).toList();
  }

  if (seafoodAllergic) {
    filtered = filtered.where((meal) {
      return meal.strCategory?.toLowerCase() != "seafood";
    }).toList();
  }
  if (halal) {
    filtered = filtered.where((meal) {
      return meal.strCategory?.toLowerCase() != "pork";
    }).toList();
  }

  themealDetails.value = filtered;
}

  


  Future<void> getMealDetails(String firstLetter) async {
     isLoaded.value = false;
     themealDetails.clear();

    Response response = await advanceSearchRepo.searchAdvanceDetails(firstLetter);

    if (response.statusCode == 200) {
      var jsonData = response.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('meals')) {
        List<dynamic>? meals =jsonData['meals'];
      if (meals != null && meals.isNotEmpty) {
        _originalMealList = meals.map((meal) => ProductModel.fromJson(meal)).toList();
        themealDetails.assignAll(_originalMealList);
        isLoaded.value = true;
         applyFilters(
          nutAllergic: isNutAllergic.value,
          veganOnly: isVegan.value,
          seafoodAllergic: isSeafoodAllergic.value,
          halal: isHalal.value,
        );
      } else {
        print(" No meals found in API response");
      }
    } else {
      print("Failed to fetch meal details: ${response.statusText}");
      }
    }
  }
}