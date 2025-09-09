
import 'package:food/data/api/food_api_client.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

class PopularProductRepo extends GetxService{
  final FoodApiClient apiFoodClient;
  PopularProductRepo({required this.apiFoodClient

  });
    Future<Response> getPopularProductList() async {
    return await apiFoodClient.getFoodData(Appconstants.categorySeaFood);
     //return await apiFoodClient.getFoodData(Appconstants.demoFood);
  }

}