

import 'package:flutter/material.dart';
import 'package:food/controllers/food_history_controller.dart';
import 'package:food/data/respository/popular_product_repo.dart';
import 'package:food/models/food_history_model.dart';
import 'package:food/models/product_model.dart';
import 'package:get/get.dart';

class PopularProductController extends GetxController {
  final PopularProductRepo popularProductRepo;

  PopularProductController({required this.popularProductRepo});

  List<ProductModel> _mealList = []; // Stores meals with IDs
  List<ProductModel> get mealList => _mealList;

  bool _isLoaded = false;
  bool get isLoaded => _isLoaded;

  int _quantity = 0;
  int get quantity => _quantity;

  int _numHistoryFood = 0;
  int get historyFood =>_numHistoryFood+_quantity;



  late FoodHistoryController _foodHistory;


  Future<void> getMealsByCategory() async {
    Response response2 = await popularProductRepo.getPopularProductList();

    if (response2.statusCode == 200) {
      var jsonData = response2.body;
      if (jsonData is Map<String, dynamic> && jsonData.containsKey('meals')) {
        _mealList = ProductModel.fromJsonList(jsonData['meals']);

      } else {
      }
      _isLoaded = true;
      update();
    } else {
      print(" Failed to fetch meals ");
    }
  }
  void setQuantity (bool isIncrement){
    if(isIncrement){
      _quantity=checkQuantity(_quantity+=1);
    }else{
      _quantity=checkQuantity(_quantity-=1);
    }
    update();
  }
  int checkQuantity(int quantity){
    if((_numHistoryFood+quantity)<0){
      Get.snackbar("Error:",  "item can't be less than 0",
      backgroundColor: Colors.white,
      colorText: Colors.black
      );
      if(_numHistoryFood>0){
        _quantity = -_numHistoryFood;
        return _quantity;
      }
      return 0;
    }else{
      return quantity;
    }
  }
  void initFood(ProductModel product,FoodHistoryController foodHistory){
    _quantity =0;
    _numHistoryFood=0;
    _foodHistory = foodHistory;
    var exist = false;
    exist = _foodHistory.existedFood(product);
    if(exist){
      _numHistoryFood = _foodHistory.getQuantity(product); 
    }
  }
  void addItem(ProductModel product){
      _foodHistory.addItem(product, _quantity);
      _quantity =0;
      _numHistoryFood = _foodHistory.getQuantity(product);
      update();
    }
  int get totalItems{
    return _foodHistory.totalItem;
  }
  List<FoodHistoryModel> get getItems{
    return _foodHistory.getItems;
  }
  }


