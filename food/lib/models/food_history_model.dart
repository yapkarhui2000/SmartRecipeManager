

import 'package:food/models/product_model.dart';

class FoodHistoryModel {
  final String idMeal;
  final String strMeal;
  final String? strCategory;
  final String strMealThumb;
  final int? quantity;
  final bool isExist;
  final String? time; 
  final String? strTags;
  ProductModel? product;

  FoodHistoryModel({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    required this.strMealThumb,
    required this.quantity,
    required this.isExist,
    this.strTags,
    this.time,
    this.product,
  });

factory FoodHistoryModel.fromJson(Map<String, dynamic> json) {

  return FoodHistoryModel(
    idMeal: json['idMeal'],
    strMeal: json['strMeal'] ?? "Unknown Meal",
    strCategory: json['strCategory'] ?? "Unknown", 
    strMealThumb: json['strMealThumb'] ?? "",
    quantity: json['quantity'],
    isExist: json['isExist'],
    time: json['time'],
    strTags: json['strTags'],
    product: ProductModel.fromJson(json['product']),
  );
}
}