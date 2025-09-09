import 'package:food/details/meal_details.dart';
import 'package:food/details/popular_food_details.dart';
import 'package:food/details/recommended_food_details.dart';
import 'package:food/models/product_model.dart';
import 'package:food/page/main_page/favourite_page.dart';
import 'package:food/page/main_page/home_page.dart';
import 'package:food/page/main_page/randomizer_page.dart';
import 'package:food/page/search_page/advance_search_page.dart';
import 'package:food/page/search_page/search_category_page.dart';
import 'package:food/page/search_page/search_page.dart';
import 'package:food/page/account_page/sign_in_page.dart';
import 'package:food/page/main_page/splash_page.dart';
import 'package:get/get.dart';

class RoutesHelper {
  static const String splashPage = '/splash-page';
  static const String toHomePage = "/";
  static const String popularFood = "/popular-food";
  static const String recommendedFood = "/recommended-food";
  static const String favouritePage = "/favourite-page";
  static const String toSignInPage = "/signin-page";
  static const String toSearchPage = "/search-page";
  static const String mealDetailsPage = "/meal-page";
  static const String randomMealPage = "/random-page";
  static const String categoryOptionPage = "/category-page";
  static const String advanceSearchPage = '/advance-page';

  static String getSplashPage() => '$splashPage';
  static String getHomePage() => '$toHomePage';
  static String getPopularFood(String pageID,String page) => '$popularFood?pageId=$pageID&page=$page'; 
  static String getRecommendedFood(String id,String page) => '$recommendedFood?pageId=$id&page=$page';
  static String getFavouritePage() =>"$favouritePage";
  static String getSignInPage()=>"$toSignInPage";
  static String getSearchPage()=>"$toSearchPage";
  static String getMealDetailsPage() => mealDetailsPage;
  static String getRandomMealPage()=>"$randomMealPage";
  static String getCategoryPage()=>"$categoryOptionPage";
  static String getAdvanceSearchPage()=>"$advanceSearchPage";


  static List<GetPage> routes = [
    GetPage(
      name: splashPage, 
      page: ()=>SplashScreen()
      ),
    GetPage(
      name: toHomePage,
      page: () => Homepage(),
    ),

    GetPage(
      name: popularFood,
      page: () {
        var pageId = Get.parameters['pageId'] ?? '';
        var page = Get.parameters['page']?? '';
        return PopularFoodDetails(pageID: pageId, page: page);
      },
      transition: Transition.fadeIn,
    ),

    GetPage(
      name: recommendedFood,
      page: () {
        var pageId = Get.parameters['pageId'] ?? '';
        var page = Get.parameters['page']?? '';
        return RecommendedFoodDetails(pageID: pageId, page: page);
      },
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: favouritePage,
      page: (){
        return FavouritePage();
      },
      transition: Transition.fadeIn,
    ),
    GetPage(
    name: toSignInPage, 
    page: (){
      return SigninPage();
    }),
    GetPage(
      name:toSearchPage,
      page: (){
        return SearchPage();
      }
      ),
      GetPage(
      name: mealDetailsPage,
      page: () {
        var args = Get.arguments as Map<String, dynamic>;
        var product = args['product'] as ProductModel;
        var page = args['page'] ?? '';
        return MealDetails(product: product, page: page);
      },
      transition: Transition.fadeIn,
    ),
    GetPage(name: randomMealPage, 
    page: (){
      return RandomizerPage();
    },
    transition: Transition.zoom,
    ),
     GetPage(name: categoryOptionPage, 
    page: (){
      return SearchCategoryPage();
    },
    transition: Transition.zoom,
    ),   
    GetPage(name: advanceSearchPage, 
    page: (){
      return AdvanceSearchPage();
    },
    transition: Transition.fadeIn,
    ),
  ];
}
