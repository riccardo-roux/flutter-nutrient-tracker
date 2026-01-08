import 'dart:collection';

import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/chicken.dart';

HashMap<String, Food> foods = HashMap.fromEntries([
  MapEntry("Raw egg", getChickenEgg(false)),
  MapEntry("Raw egg (will be cooked)", getChickenEgg(true)),
]);
