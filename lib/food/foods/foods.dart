import 'dart:collection';

import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/foods/beef.dart';
import 'package:flutter_nutrient_tracker/food/foods/blackberry.dart';
import 'package:flutter_nutrient_tracker/food/foods/broccoli.dart';
import 'package:flutter_nutrient_tracker/food/foods/butter.dart';
import 'package:flutter_nutrient_tracker/food/foods/chicken_egg.dart';
import 'package:flutter_nutrient_tracker/food/foods/chicken_heart.dart';
import 'package:flutter_nutrient_tracker/food/foods/dairy.dart';
import 'package:flutter_nutrient_tracker/food/foods/extra_virgin_olive_oil.dart';
import 'package:flutter_nutrient_tracker/food/foods/sardine.dart';
import 'package:flutter_nutrient_tracker/food/foods/spinach.dart';

HashMap<String, Food> getFoods(bool? isMale) {
  return HashMap.fromEntries([
    MapEntry("Raw egg", getChickenEgg(false, isMale)),
    MapEntry("Raw egg (will be cooked)", getChickenEgg(true, isMale)),
    MapEntry(
      "Canned sardines, in olive oil, drained",
      getSardineCannedInOliveOilDrained(isMale),
    ),
    MapEntry("85% raw lean ground beef", getRaw85PercentLeanGroundBeef(isMale)),
    MapEntry("Unsalted 80% fat butter", getUnsalted80PercentFatButter(isMale)),
    MapEntry("Extra virgin olive oil", getExtraVirginOliveOil(isMale)),
    MapEntry("Frozen broccoli", getFrozenBroccoli(isMale)),
    MapEntry("Frozen spinach", getRawFrozenSpinach(isMale)),
    MapEntry("Plain greek yogourt", getPlainGreekYogourt(isMale)),
    MapEntry("Frozen blackberry", getFrozenBlackberry(isMale)),
    MapEntry("Raw chicken heart", getRawChickenHeart(isMale)),
  ]);
}
