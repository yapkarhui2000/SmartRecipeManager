import 'package:flutter/material.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_icon.dart';
import 'package:food/widgets/app_text_field.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';
import 'package:food/controllers/advance_search_controller.dart';
class AdvanceSearchPage extends StatelessWidget {
  const AdvanceSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    var searchController = TextEditingController();
    final AdvanceSearchController advanceSearchController =
        Get.put(AdvanceSearchController(advanceSearchRepo: Get.find()));


    return Scaffold(
      appBar: AppBar(
        title: const Text("Advance search"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: Dimensions.width20, vertical: Dimensions.height20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppTextField(
              hintText: "Search",
              textEditingController: searchController,
              suffixIcon: GestureDetector(
                onTap: () {
                  String userInput = searchController.text.trim();
                  if (userInput.isNotEmpty) {
                    advanceSearchController.getMealDetails(userInput);
                  } else {
                    print("Search input is empty!");
                  }
                },
                child: AppIcon(
                  icon: Icons.search,
                  iconColour: Colors.blue,
                  backgroundColour: Colors.white,
                ),
              ),
            ),
             SizedBox(height: Dimensions.height20),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Obx(() => GestureDetector(
                  onTap: () {
                    advanceSearchController.isNutAllergic.value = !advanceSearchController.isNutAllergic.value;
                    advanceSearchController.applyFilters(
                      nutAllergic: advanceSearchController.isNutAllergic.value,
                      seafoodAllergic: advanceSearchController.isSeafoodAllergic.value,
                      halal: advanceSearchController.isHalal.value,
                      veganOnly: advanceSearchController.isVegan.value,
                    );
                  },
                  
                    child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.width10,
                      vertical: Dimensions.height10,
                    ),
                    decoration: BoxDecoration(
                      color: advanceSearchController.isNutAllergic.value ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(Dimensions.radius15),
                      boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    )]),
                    child: Center(
                      child:Bigtext(
                        text: "Nut Allergy",
                        color: Colors.white,)),
                    )
                    )), 
                    Obx(() => GestureDetector(
                  onTap: () {
                     advanceSearchController.isVegan.value = !advanceSearchController.isVegan.value;
                     advanceSearchController.applyFilters(
                      nutAllergic: advanceSearchController.isNutAllergic.value,
                      seafoodAllergic: advanceSearchController.isSeafoodAllergic.value,
                      halal: advanceSearchController.isHalal.value,
                      veganOnly: advanceSearchController.isVegan.value,
                    );
                  },
                    child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.width10,
                      vertical: Dimensions.height10,
                    ),
                    decoration: BoxDecoration(
                      color: advanceSearchController.isVegan.value ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(Dimensions.radius15),
                      boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    )]),
                    child: Center(
                      child:Bigtext(
                        text: "Vegan",
                        color: Colors.white,)),
                    )
                    )),
                    Obx(() => GestureDetector(
                  onTap: () {
                    advanceSearchController.isSeafoodAllergic.value  = !advanceSearchController.isSeafoodAllergic.value ;
                    advanceSearchController.applyFilters(
                      nutAllergic: advanceSearchController.isNutAllergic.value,
                      seafoodAllergic: advanceSearchController.isSeafoodAllergic.value,
                      halal: advanceSearchController.isHalal.value,
                      veganOnly: advanceSearchController.isVegan.value);
                  },
                    child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.width10,
                      vertical: Dimensions.height10,
                    ),
                    decoration: BoxDecoration(
                      color: advanceSearchController.isSeafoodAllergic.value ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(Dimensions.radius15),
                      boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    )]),
                    child: Center(
                      child:Bigtext(
                        text: "SeaFood",
                        color: Colors.white,)),
                    )
                    )
                    ),  
                    Obx(() => GestureDetector(
                  onTap: () {
                    advanceSearchController.isHalal.value = !advanceSearchController.isHalal.value;
                      advanceSearchController.applyFilters(
                      nutAllergic: advanceSearchController.isNutAllergic.value,
                      seafoodAllergic: advanceSearchController.isSeafoodAllergic.value,
                      halal: advanceSearchController.isHalal.value,
                      veganOnly: advanceSearchController.isVegan.value,
                    );
                  },
                    child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: Dimensions.width10,
                      vertical: Dimensions.height10,
                    ),
                    decoration: BoxDecoration(
                      color: advanceSearchController.isHalal.value ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(Dimensions.radius15),
                      boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      blurRadius: 4,
                      offset: Offset(2, 2),
                    )]),
                    child: Center(
                      child:Bigtext(
                        text: "halal",
                        color: Colors.white,)),
                    )
                    )
                    ),   
              ],
             ),
             SizedBox(height: Dimensions.height20,),

       Obx(() {
  if (advanceSearchController.isLoaded.value && advanceSearchController.themealDetails.isNotEmpty) {
    return Expanded(
      child: ListView.builder(
        physics: AlwaysScrollableScrollPhysics(), // Ensures scrolling behavior
        itemCount: advanceSearchController.themealDetails.length,
        itemBuilder: (context, index) {
          var meal = advanceSearchController.themealDetails[index];
          return GestureDetector(
            onTap: () {
                Get.toNamed(
                  RoutesHelper.getMealDetailsPage(), // no params here
                  arguments: {
                    'product': meal,
                    'page': 'meal',
                  },
                );
              },
            child: Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(Dimensions.radius15),
                  child: Image(
                    image: NetworkImage(meal.strMealThumb),
                    width: Dimensions.width20 * 15,
                    height: Dimensions.height20 * 5,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(height: Dimensions.height10),
                Text(
                  meal.strMeal,
                  style: TextStyle(fontSize: Dimensions.fontSize14, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
                const Divider(),
              ],
            ),
          );
        },
      ),
    );
  } else {
    return const Center(
      child: Text("No search results yet."),
    );
  }
}),
          ]),
        ));
      } 
    }
