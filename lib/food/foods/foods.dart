import 'dart:collection';

import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/chicken.dart';
import 'package:flutter_nutrient_tracker/food/foods/sardine.dart';

HashMap<String, Food> getFoods(bool? isMale) {
  return HashMap.fromEntries([
    MapEntry("Raw egg", getChickenEgg(false, isMale)),
    MapEntry("Raw egg (will be cooked)", getChickenEgg(true, isMale)),
    MapEntry(
      "Canned sardines, in olive oil, drained",
      getSardineCannedInOliveOilDrained(isMale),
    ),
  ]);
}
