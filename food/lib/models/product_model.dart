import 'package:food/models/ingredient_model.dart';

class ProductModel {
  final String idMeal;
  final String strMeal;
  final String? strCategory;
  final String? strArea;
  final String strInstructions;
  final String strMealThumb;
  final String? strYoutube;
  final String? strSource;
  final String? strTags;
  final List<Ingredient> ingredients;

  ProductModel({
    required this.idMeal,
    required this.strMeal,
    this.strCategory,
    this.strArea,
    required this.strInstructions,
    required this.strMealThumb,
    this.strYoutube,
    this.strTags,
    this.strSource,
    required this.ingredients,
  });

factory ProductModel.fromJson(Map<String, dynamic> json) {
  if (json['idMeal'] == null) {
    throw Exception("❌ Invalid JSON: Missing meal ID");
  }

 List<Ingredient> extractedIngredients = [];

for (int i = 1; i <= 20; i++) {
  String? ingredient = json['strIngredient$i']?.trim();
  String? measure = json['strMeasure$i']?.trim();

  if (ingredient != null && ingredient.isNotEmpty) {
    extractedIngredients.add(
      Ingredient.fromRaw(ingredient, measure ?? "N/A")
    );
  }
}


  return ProductModel(
    idMeal: json['idMeal'],
    strMeal: json['strMeal'] ?? "Unknown Meal",
    strCategory: json['strCategory'] ?? "Unknown",
    strArea: json['strArea'] ?? "Unknown",
    strInstructions: json['strInstructions'] ?? "No instructions available",
    strMealThumb: json['strMealThumb'] ?? "",
    strYoutube: json['strYoutube'] ?? "",
    strSource: json['strSource'] ?? "",
    strTags: json['strTags'],
    ingredients: extractedIngredients,
  );
}

  // Convert object back to JSON
  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'idMeal': idMeal,
      'strMeal': strMeal,
      'strCategory': strCategory,
      'strArea': strArea,
      'strInstructions': strInstructions,
      'strMealThumb': strMealThumb,
      'strYoutube': strYoutube,
      'strSource': strSource,
      'strTags': strTags,
    };

    // Add ingredients dynamically
    if (ingredients.isNotEmpty) {
      for (int i = 0; i < ingredients.length; i++) {
        json['strIngredient${i + 1}'] = ingredients[i].name;
        json['strMeasure${i + 1}'] = ingredients[i].measure;
      }
    }

    return json;
  }

  
  static List<ProductModel> fromJsonList(List<dynamic>? jsonList) {
    if (jsonList == null || jsonList.isEmpty) {
      return [];
    }
    return jsonList.map((meal) => ProductModel.fromJson(meal)).toList();
  }
  List<Ingredient> scaledIngredients(int multiplier) {
  return ingredients.map((ingredient) {
    return Ingredient(
      name: ingredient.name,
      measure: ingredient.measure,
      amount: ingredient.amount != null ? ingredient.amount! * multiplier : null,
    );
  }).toList();
}
}
