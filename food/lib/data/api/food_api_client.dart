

import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

class FoodApiClient extends GetConnect implements GetxService{
  late String token;
  final String foodUrl;
  // ignore: unused_field
  late Map<String, String> _mainHeaders;

  FoodApiClient({
    required this.foodUrl
  }){ 
    baseUrl =foodUrl;
    timeout =const Duration(seconds: 30);
    token = Appconstants.token;
    _mainHeaders ={
      'Content-type': 'application/json; charset=UTF-8',
      'Authorization': 'Bearer $token',
    };
  }
 
Future<Response> getFoodData(String foodURL) async {
  try {
    Response response = await get(foodURL);

    if (response.statusCode == 200) {
      return response;
    } else {
      return Response(statusCode: response.statusCode, statusText: "Error: ${response.statusText}");
    }
  } catch (e) {
    return Response(statusCode: 500, statusText: "Exception: $e");
  }
}
 

}