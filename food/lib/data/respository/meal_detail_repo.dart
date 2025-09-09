

import 'package:food/data/api/food_api_client.dart';
import 'package:get/get.dart';

class MealDetailRepo extends GetxService {
  final FoodApiClient apiFoodClient;

  MealDetailRepo({required this.apiFoodClient});

 Future<Response> getMealDetails(String mealID) async {
  String url = "/api/json/v1/1/lookup.php?i=$mealID";
 return await apiFoodClient.getFoodData(url);
}
}

