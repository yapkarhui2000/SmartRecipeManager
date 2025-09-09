import 'package:flutter/material.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/helper/dependencies.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/app_constants.dart';
import 'package:get/get.dart';

Future <void>  main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await init();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PopularProductController>(builder: (_){
      return GetBuilder<RecommendedProductController>(builder: (_){
        return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: Appconstants.appName,

      //home:AdvanceSearchPage(),
      initialRoute: RoutesHelper.getSplashPage(),
      getPages: RoutesHelper.routes,
    );
      });
    });
  }
}
