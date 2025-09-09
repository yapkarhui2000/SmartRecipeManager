import 'dart:math';
import 'package:flutter/material.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/controllers/search_meal_controller.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:get/get.dart';

class RandomizerPage extends StatefulWidget {
  const RandomizerPage({super.key});

  @override
  State<RandomizerPage> createState() => _RandomizerPageState();
}

class _RandomizerPageState extends State<RandomizerPage> {
  final FoodHistoryController foodHistoryController = Get.find();
  final SearchMealController searchMealController = Get.put(SearchMealController(mealSearchRepo: Get.find()));

  int? selectedIndex;

  void selectRandomMeal() {
    final items = foodHistoryController.getItems;
    if (items.isNotEmpty) {
      setState(() {
        selectedIndex = Random().nextInt(items.length);
      });
    } else {
      setState(() {
        selectedIndex = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final historyItems = foodHistoryController.getItems;

    return Scaffold(
      appBar: AppBar(title: const Text("Random from History")),
      body: Center(
        child: historyItems.isEmpty
            ?  Text("No meals in history. Add some first.")
            : selectedIndex == null
                ?  Text("Press the button to pick a random meal.")
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        historyItems[selectedIndex!].strMeal,
                        style: TextStyle(
                          fontSize: Dimensions.fontSize26,
                          fontWeight: FontWeight.bold,
                        ),
                        textAlign: TextAlign.center,
                      ),
                       SizedBox(height: Dimensions.height10),
                      GestureDetector(
                        onTap: () async {
                          String mealName = historyItems[selectedIndex!].strMeal;
                          await searchMealController.getMealDetails(mealName);
                          if (searchMealController.mealDetails.isNotEmpty) {
                            Get.toNamed(
                              RoutesHelper.getMealDetailsPage(),
                              arguments: {
                                'product': searchMealController.mealDetails.first,
                                'page': 'meal',
                              },
                            );
                          }
                        },
                        child: Image.network(
                          historyItems[selectedIndex!].strMealThumb,
                          width: Dimensions.width40 * 20,
                        ),
                      ),
                    ],
                  ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: selectRandomMeal,
        child: const Icon(Icons.shuffle),
      ),
    );
  }
}
