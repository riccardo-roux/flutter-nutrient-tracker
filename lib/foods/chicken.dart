import 'package:flutter_nutrient_tracker/database.dart';

const double EGG_MASS_IN_G = 50;
const double EGG_PRICE = 0.24;

Food chickenEgg = Food(
  carbs: Carbs(
    total_carbs_per_kg: 11.2,
    fibers_per_kg: 0,
    sugars_per_kg: 11.2,
    added_sugars_per_kg: 0,
    net_carbs_per_kg: 11.2,
    starches_per_kg: 0,
  ),
  lipids: Lipids(
    cholesterol_per_kg: 3.730,
    saturated_per_kg: 32.7,
    monounsaturated_per_kg: 40.8,
    polyunsaturated_per_kg: 14.1,
    omega3_per_kg: 0.7,
    omega6_per_kg: 13.1,
    trans_fat_per_kg: 0,
  ),
  price_per_kg: EGG_PRICE * 1000 / EGG_MASS_IN_G,
  proteins: Proteins(),
  vitamins: Vitamins(),
  minerals: Minerals(),
);
