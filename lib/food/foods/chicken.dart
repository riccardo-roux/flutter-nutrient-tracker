import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/food.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

const double EGG_MASS_IN_G = 50;
const double EGG_PRICE = 0.24;

Food rawChickenEgg = Food(
  price: Quantity.exact(EGG_PRICE * 1000 / EGG_MASS_IN_G),
  total_kcal: Quantity.exact(1550),
  vitamins: Vitamins(
    b1: QuantityWithAbsorption.raw(Quantity.exact(0.0007)),
    b2: QuantityWithAbsorption.raw(Quantity.exact(0.0051)),
    b3: QuantityWithAbsorption.raw(Quantity.exact(0.0006)),
    b5: QuantityWithAbsorption.raw(Quantity.exact(0.014)),
    b6: QuantityWithAbsorption.raw(Quantity.exact(0.0012)),
    b12: QuantityWithAbsorption.raw(Quantity.exact(0.0000111)),
    folate: QuantityWithAbsorption.raw(Quantity.exact(0.00044)),
    a: QuantityWithAbsorption.raw(Quantity.exact(0.0014933)),
    c: QuantityWithAbsorption.raw(Quantity.exact(0)),
    d: QuantityWithAbsorption.raw(Quantity.exact(0.02175)),
    e: QuantityWithAbsorption.raw(Quantity.exact(0.0103)),
    k: QuantityWithAbsorption.raw(Quantity.exact(0.000003)),
  ),
  minerals: Minerals(
    calcium: QuantityWithAbsorption.raw(Quantity.exact(0.5)),
    copper: QuantityWithAbsorption.raw(Quantity.exact(0.0001)),
    iron: QuantityWithAbsorption.raw(Quantity.exact(0.0119)),
    magnesium: QuantityWithAbsorption.raw(Quantity.exact(0.1)),
    manganese: QuantityWithAbsorption.raw(Quantity.exact(0.0003)),
    phosphorus: QuantityWithAbsorption.raw(Quantity.exact(1.72)),
    potassium: QuantityWithAbsorption.raw(Quantity.exact(1.26)),
    selenium: QuantityWithAbsorption.raw(Quantity.exact(0.000308)),
    sodium: QuantityWithAbsorption.raw(Quantity.exact(1.24)),
    zinc: QuantityWithAbsorption.raw(Quantity.exact(0.0105)),
  ),
  carbs: Carbs(
    total: Quantity.exact(11.2),
    fibers: Quantity.exact(0),
    net: Quantity.exact(11.2),
    starches: Quantity.exact(0),
    sugars: Quantity.exact(11.2),
    added_sugars: Quantity.exact(0),
  ),
  lipids: Lipids(
    cholesterol: Quantity.exact(3.730),
    total: Quantity.exact(106.1),
    saturated: Quantity.exact(32.7),
    monounsaturated: Quantity.exact(40.8),
    polyunsaturated: Quantity.exact(14.1),
    omega3: Omega3(total: Quantity.exact(0.7)),
    omega6: Quantity.exact(13.1),
    trans: Quantity.exact(0),
  ),
  proteins: Proteins(total: QuantityWithAbsorption.raw(Quantity.exact(125.8))),
);
