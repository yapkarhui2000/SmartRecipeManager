
import 'package:flutter/material.dart';
import 'package:food/data/respository/food_history_repo.dart';
import 'package:food/models/food_history_model.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';

class FoodHistoryController extends GetxController {
  final FoodHistoryRepo foodHistoryRepo;
  FoodHistoryController({required this.foodHistoryRepo});

  Map<String,FoodHistoryModel> _items={};
  Map <String,FoodHistoryModel> get items =>_items;

  void addItem(ProductModel product, int quantity){
    var totalQuantity =0;
    if(_items.containsKey(product.idMeal)){
        _items.update(product.idMeal,(value){
          totalQuantity = value.quantity! + quantity;
          return FoodHistoryModel(
      idMeal: value.idMeal, 
      strMeal: value.strMeal, 
      strMealThumb: value.strMealThumb, 
      quantity: value.quantity!+quantity, 
      isExist: true,
      time:DateTime.now().toString() ,
      product: product,
      );
        });
        if(totalQuantity<=0){
          _items.remove(product.idMeal);
        }
    }else{
      if (quantity > 0) {
      _items.putIfAbsent(product.idMeal, () => FoodHistoryModel(
      idMeal: product.idMeal, 
      strMeal: product.strMeal, 
      strMealThumb: product.strMealThumb, 
      quantity: quantity, 
      isExist: true,
      time: DateTime.now().toString(),
      product: product,
      ));
    } else {
      Get.snackbar("Error:", "add item must be more than 0",
        backgroundColor: Colors.white,
        colorText: Colors.black
      );  
    }
    }
    update();
  }
  bool existedFood(ProductModel product){
    if(_items.containsKey(product.idMeal)){
      return true;
    }
    return false;
  }

 int getQuantity(ProductModel product){
    var quantity=0;
    if(_items.containsKey(product.idMeal)){
      _items.forEach((key,value){
        if(key==product.idMeal){
          quantity = value.quantity!;
        }
      });
    }
    return quantity;
  }
  int get totalItem{
    var totalQuantity =0;
    _items.forEach((key, value) {
      totalQuantity +=value.quantity!;
    });
    return totalQuantity;
  } 
  List<FoodHistoryModel> get getItems{
   return  _items.entries.map((e){
      return e.value;
    }).toList();
  }


}