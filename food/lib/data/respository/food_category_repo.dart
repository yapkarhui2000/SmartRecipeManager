
import 'package:food/data/api/food_api_client.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

class FoodCategoryRepo extends GetxService{
  final FoodApiClient apiFoodClient;
  FoodCategoryRepo({required this.apiFoodClient

  });
    Future<Response> getCategoryType() async {
    return await apiFoodClient.getFoodData(Appconstants.category);
  }

}