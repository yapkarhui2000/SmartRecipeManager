

import 'package:food/data/api/food_api_client.dart';
import 'package:get/get.dart';

class AdvanceSearchRepo extends GetxService {
  final FoodApiClient apiFoodClient;

  AdvanceSearchRepo({required this.apiFoodClient});

 Future<Response> searchAdvanceDetails(String name) async {
  String url = "/api/json/v1/1/search.php?s=$name";
 return await apiFoodClient.getFoodData(url);
}
}

