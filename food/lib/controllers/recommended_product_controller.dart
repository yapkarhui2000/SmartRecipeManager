

import 'package:food/data/respository/recommended_product_repo.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';

class RecommendedProductController extends GetxController {
  final RecommendedProductRepo recommendedProductRepo;

  RecommendedProductController({required this.recommendedProductRepo});

  List<ProductModel> _recommendedMealList = []; // Stores meals with IDs
  List<ProductModel> get recommendedMealList => _recommendedMealList;

  bool _isLoaded = false;
  bool get isLoaded => _isLoaded;
  

  // Fetch meals by category
  Future<void> getRecommendedCategory() async {
    Response response2 = await recommendedProductRepo.getRecommendedProductList();

    if (response2.statusCode == 200) {
      var jsonData = response2.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('meals')) {
       _recommendedMealList = ProductModel.fromJsonList(jsonData['meals']);
        //print("Successfully fetched ");
      } else {
        //print("No meals found ");
      }
      _isLoaded = true;
      update();
    } else {
      //print(" Failed to fetch meals ");
    }
  }
}

