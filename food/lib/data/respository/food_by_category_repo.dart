

import 'package:food/data/api/food_api_client.dart';
import 'package:get/get.dart';

class FoodByCategoryRepo extends GetxService {
  final FoodApiClient apiFoodClient;

  FoodByCategoryRepo({required this.apiFoodClient});

 Future<Response> getMealsByCategory(String categoryName) async {
  String url = "/api/json/v1/1/filter.php?c=$categoryName";
 return await apiFoodClient.getFoodData(url);
}
}

