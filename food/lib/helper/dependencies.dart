

//import 'package:food/controllers/auth_controller.dart';
import 'package:food/controllers/advance_search_controller.dart';
import 'package:food/controllers/auth_controller.dart';
import 'package:food/controllers/food_by_category_controller.dart';
import 'package:food/controllers/food_category_controller.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/controllers/meal_detail_controller.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/controllers/search_meal_controller.dart';
import 'package:food/controllers/user_controller.dart';
import 'package:food/data/api/api_client.dart';
import 'package:food/data/api/food_api_client.dart';
import 'package:food/data/respository/advance_search_repo.dart';
import 'package:food/data/respository/auth_repo.dart';
import 'package:food/data/respository/food_by_category_repo.dart';
import 'package:food/data/respository/food_category_repo.dart';
import 'package:food/data/respository/food_history_repo.dart';
import 'package:food/data/respository/meal_detail_repo.dart';
import 'package:food/data/respository/meal_search_repo.dart';
import 'package:food/data/respository/popular_product_repo.dart';
import 'package:food/data/respository/recommended_product_repo.dart';
import 'package:food/data/respository/user_repo.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future <void> init ()async{
  final sharedPreferences = await SharedPreferences.getInstance();
  Get.lazyPut(()=>sharedPreferences);
  //api client
  Get.lazyPut(()=>ApiClient(appBaseUrl: Appconstants.baseUrl));
  Get.lazyPut(()=>FoodApiClient(foodUrl: Appconstants.baseFoodUrl));
  //repos
  Get.lazyPut(()=>PopularProductRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>MealDetailRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>RecommendedProductRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>MealSearchRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>FoodHistoryRepo(sharedPreferences: Get.find()));
  Get.lazyPut(()=>AuthRepo(apiClient: Get.find(), sharedPreferences: Get.find()));
  Get.lazyPut(()=>UserRepo(apiClient: Get.find()));
  Get.lazyPut(()=>FoodCategoryRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>FoodByCategoryRepo(apiFoodClient: Get.find()));
  Get.lazyPut(()=>AdvanceSearchRepo(apiFoodClient: Get.find()));
  //controllers
  Get.lazyPut(()=>PopularProductController(popularProductRepo: Get.find()));
  Get.lazyPut(()=>MealDetailController(mealDetailRepo: Get.find()));
  Get.lazyPut(()=>RecommendedProductController(recommendedProductRepo: Get.find()));
  Get.put(FoodHistoryController(foodHistoryRepo: Get.find()), permanent: true);
  Get.lazyPut(()=>AuthController(authRepo: Get.find()));
  Get.lazyPut(()=>UserController(userRepo: Get.find()));
  Get.lazyPut(()=>SearchMealController(mealSearchRepo: Get.find()));
  Get.put(FoodCategoryController(foodCategoryRepo: Get.find()), permanent: true);
  Get.put(FoodByCategoryController(foodByCategoryRepo: Get.find()),permanent: true);
  Get.put(AdvanceSearchController(advanceSearchRepo: Get.find()));
}