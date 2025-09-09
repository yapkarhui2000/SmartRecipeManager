import 'package:flutter/material.dart';
import 'package:food/controllers/food_category_controller.dart';
import 'package:food/details/available_meal_list.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/big_text.dart';
import 'package:get/get.dart';

class SearchCategoryPage extends StatelessWidget {
  const SearchCategoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Select a Category"),
        backgroundColor: Colors.lightBlue,
      ),
      body: Obx(() {
        final controller = Get.find<FoodCategoryController>();

        if (!controller.isLoaded.value) {
          return const Center(child: CircularProgressIndicator());
        }

        return ListView.builder(
          itemCount: controller.categoryList.length,
          itemBuilder: (context, index) {
            var category = controller.categoryList[index];
            return GestureDetector(
              onTap: () {
                Get.to(() => AvailableMealList(category: category.strCategory));
              },
              child: Container(
                margin:  EdgeInsets.symmetric(horizontal: Dimensions.height15, vertical: Dimensions.height15),
                padding:  EdgeInsets.all(Dimensions.radius15),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(Dimensions.radius15),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.1),
                      blurRadius: 6,
                      offset: const Offset(0, 3),
                    )
                  ],
                ),
                child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(Dimensions.radius15),
                    child: Image.network(
                      category.strCategoryThumb,
                      height: Dimensions.height20*3,
                      width: Dimensions.width20*5,
                      fit: BoxFit.cover,
                    ),
                  ),
                   SizedBox(width: Dimensions.width15),
                  Expanded(
                    child: Bigtext(text: category.strCategory),
                  ),
                ],
              ),
              ),
            );
          },
        );
      }), 
    );
  }
}
