

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:get/get.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late Animation <double> animation;
  late AnimationController controller;
  Future<void>_loadResources() async {
    await Get.find<PopularProductController>().getMealsByCategory();
    await Get.find<RecommendedProductController>().getRecommendedCategory();
  }

    @override
    void initState() {
      super.initState();
      _loadResources();
      controller = AnimationController(vsync: this,duration: const Duration(seconds: 2))..forward();
      animation = CurvedAnimation(parent: controller, curve: Curves.linear);
      Timer(
       const Duration(seconds: 3),
        ()=>Get.offNamed(RoutesHelper.getSignInPage())
      );
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ScaleTransition(scale: animation,
            child: Center(child: Image.asset("assets/images/cooking2.png"),)),

        ],
      ),
    );
  }
}