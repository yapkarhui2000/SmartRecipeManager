
import 'package:food/data/api/food_api_client.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

class RecommendedProductRepo extends GetxService{
  final FoodApiClient apiFoodClient;
  RecommendedProductRepo({required this.apiFoodClient

  });
    Future<Response> getRecommendedProductList() async {
    return await apiFoodClient.getFoodData(Appconstants.categoryChicken);
  }



} 