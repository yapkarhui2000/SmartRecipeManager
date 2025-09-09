

import 'package:dots_indicator/dots_indicator.dart';
import 'package:flutter/material.dart';
import 'package:food/controllers/popular_product_controller.dart';
import 'package:food/controllers/recommended_product_controller.dart';
import 'package:food/models/product_model.dart';
import 'package:food/routes/routes_helper.dart';
import 'package:food/utils/dimension.dart';
import 'package:food/widgets/app_column.dart';
import 'package:food/widgets/big_text.dart';
import 'package:food/widgets/icon_widget.dart';
import 'package:get/get.dart';

class FoodPageBody extends StatefulWidget {

  const FoodPageBody({super.key});

  @override
  State<FoodPageBody> createState() => _FoodPageBodyState();
}

class _FoodPageBodyState extends State<FoodPageBody> {
  PageController pageController = PageController(viewportFraction: 0.85);
  var currPageValue =0.0;
  double scaleFactor = 0.8;
  final double _height = Dimensions.pageViewContainer;
  @override
  void initState(){
    super.initState();
    pageController.addListener((){
      setState(() {
        currPageValue = pageController.page!;
      });
    });
  }
  @override
  void dispose(){
    super.dispose();
    pageController.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
      GetBuilder<PopularProductController>(builder: (popularMeal){
        List<ProductModel> displayedMeals =popularMeal.mealList.length > 6 ? popularMeal.mealList.sublist(0, 6) : popularMeal.mealList;
        return popularMeal.isLoaded? Container(
      height: Dimensions.pageView,
        child: PageView.builder(
          controller: pageController,
          itemCount: displayedMeals.length,
          itemBuilder: (context,index){
          return _buildPageItem(index,popularMeal.mealList[index]);
        }),
    ):CircularProgressIndicator(
      color: Colors.blue,
    );
      }),
      GetBuilder<PopularProductController>(builder: (popularMeal){
         int dotsToShow = popularMeal.mealList.length > 6 ? 6 : popularMeal.mealList.length;
        return   DotsIndicator(
      dotsCount: dotsToShow > 0 ? dotsToShow : 1,
      position: currPageValue,
      decorator: DotsDecorator(
      activeColor: Colors.blue,
      shape: const Border(),
      activeShape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radius5)),
    ),
      );
      }),
      SizedBox(height: Dimensions.height15,),
      //Popular
      Column(
        children: [
        Container(
          margin: EdgeInsets.only(left: Dimensions.width40,),
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(top:Dimensions.height60),
              child: Bigtext(text: "Recommended"),
            ),
          ],
        )
      ),
 GetBuilder<RecommendedProductController>(builder: (recommendedMeal) {
  List<ProductModel> displayRecommendedMeal =recommendedMeal.recommendedMealList.length > 7 ? recommendedMeal.recommendedMealList.sublist(0, 7) : recommendedMeal.recommendedMealList;
    return recommendedMeal.isLoaded
        ? ListView.builder(
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemCount: displayRecommendedMeal.length,
            itemBuilder: (context, index2) {
              return GestureDetector(
                onTap: (){
                  Get.toNamed(RoutesHelper.getRecommendedFood(displayRecommendedMeal[index2].idMeal.toString(),"Recommended"));
                },
                child: Container(
                  margin: EdgeInsets.only(
                      left: Dimensions.width20,
                      right: Dimensions.width20,
                      bottom: Dimensions.height10),
                  child: Row(
                    children: [
                      // Image section
                      Container(
                          width: Dimensions.listViewImgSize,
                          height: Dimensions.listViewImgSize,
                          decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.circular(Dimensions.radius20),
                              color: Colors.white30,
                              image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image:
                                      NetworkImage(recommendedMeal.recommendedMealList[index2].strMealThumb)
                                      )
                                      )
                                      ),
                      // Text section
                      Expanded(
                        child: Container(
                          height: Dimensions.listViewTxtSize,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(Dimensions.radius20),
                              bottomRight: Radius.circular(Dimensions.radius20),
                            ),
                            color: Colors.white,
                          ),
                          child: Padding(
                            padding: EdgeInsets.only(
                                left: Dimensions.width10,
                                right: Dimensions.width10),
                            child: Column(
                              children: [
                                Bigtext(text: recommendedMeal.recommendedMealList[index2].strMeal),
                                SizedBox(height: Dimensions.height15),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                  children: [
                                    IconAndTextWidget(
                                        icon: Icons.circle_sharp,
                                        text: "easy",
                                        iconColor: Colors.green),
                                    IconAndTextWidget(
                                        icon: Icons.access_time_rounded,
                                        text: "20mins",
                                        iconColor: Colors.orange)
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            })
        : CircularProgressIndicator(
            color: Colors.blue,
          );
  },
)
],
      )]
    );
  }

  Widget _buildPageItem(int index, ProductModel mealList) {
  Matrix4 matrix = new Matrix4.identity();
  if(index ==currPageValue.floor()){
    var currScale = 1-(currPageValue-index)*(1-scaleFactor);
    var currTrans =_height * (1-currScale)/2;
    matrix = Matrix4.diagonal3Values(1,currScale,1)..setTranslationRaw(0, currTrans, 0);
  }else if (index == currPageValue.floor()+1){
    var currScale = scaleFactor + (currPageValue-index +1)* (1-scaleFactor);
    var currTrans =_height * (1-currScale)/2;
    matrix = Matrix4.diagonal3Values(1,currScale,1);
    matrix = Matrix4.diagonal3Values(1,currScale,1)..setTranslationRaw(0, currTrans, 0);
  }else if (index == currPageValue.floor()-1){
    var currScale = 1-(currPageValue-index)*(1-scaleFactor);
    var currTrans =_height * (1-currScale)/2;
    matrix = Matrix4.diagonal3Values(1,currScale,1);
    matrix = Matrix4.diagonal3Values(1,currScale,1)..setTranslationRaw(0, currTrans, 0);
  }else{
    var currScale =0.8;
     matrix = Matrix4.diagonal3Values(1,currScale,1)..setTranslationRaw(0, _height*(1-scaleFactor)/2, 0);
  }
  return Transform(
    transform: matrix,
    child: Stack(
      children: [
        GestureDetector(
        onTap: (){
          Get.toNamed(RoutesHelper.getPopularFood(index.toString(),"Popular"));
        },
          child: Container(
            height: Dimensions.pageViewContainer,
            margin: EdgeInsets.only(left: Dimensions.width10, right: Dimensions.width8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radius30),
              color: index.isEven
                  ? Color.fromARGB(255, 57, 153, 180)
                  : Color.fromARGB(255, 55, 59, 169),
              image: DecorationImage(
                image:  NetworkImage(mealList.strMealThumb),
                fit: BoxFit.cover, // Added to properly scale the image
              ),
            ),
          ),
        ), Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            height: Dimensions.pageViewTextContainer,
            margin: EdgeInsets.only(left: Dimensions.width40, right: Dimensions.width40,bottom: Dimensions.height15),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radius20),
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color:Color(0xFFe8e8e8),
                  blurRadius: 5.0,
                  offset: Offset(0, 5)
                ),
                BoxShadow(
                  color: Colors.white,
                  offset: Offset(-5, 0)
                ),BoxShadow(
                  color: Colors.white,
                  offset: Offset(5, 0)
                )
              ]
            ),
            child: AppColumn(text: mealList.strMeal,),
        ),
    )],
    ),
  );
}

}

