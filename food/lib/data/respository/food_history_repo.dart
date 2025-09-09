

import 'package:shared_preferences/shared_preferences.dart';

class FoodHistoryRepo{
  final SharedPreferences sharedPreferences;
  FoodHistoryRepo({
    required this.sharedPreferences
  });
}