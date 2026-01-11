import 'package:flutter_nutrient_tracker/food/carbs.dart';
import 'package:flutter_nutrient_tracker/food/lipids.dart';
import 'package:flutter_nutrient_tracker/food/minerals.dart';
import 'package:flutter_nutrient_tracker/food/proteins.dart';
import 'package:flutter_nutrient_tracker/food/sugars.dart';
import 'package:flutter_nutrient_tracker/food/vitamins.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

///EACH VALUE IS IN GRAMS EXCEPT VITAMINS AND MINERALS WHICH ARE IN mg
class Food {
  Food({
    required this.mass,
    required this.additional_units,
    required this.price,
    required this.water,
    required this.total_kcal,
    required this.salt,
    required this.choline,
    required this.oxalates,
    required this.vitamins,
    required this.minerals,
    required this.carbs,
    required this.lipids,
    required this.proteins,
  });

  Food.zero()
    : this(
        mass: 0,
        additional_units: null,
        price: null,
        water: null,
        total_kcal: null,
        salt: null,
        choline: null,
        oxalates: null,
        carbs: Carbs(sugars: Sugars()),
        lipids: Lipids(omega3: Omega3()),
        minerals: Minerals(),
        proteins: Proteins(),
        vitamins: Vitamins(),
      );

  Map toJson() => {
    "mass": mass,
    "additional_units": additional_units,
    "price": price,
    "water": water,
    "total_kcal": total_kcal,
    "salt": salt,
    "choline": choline,
    "oxalates": oxalates,
    "vitamins": vitamins,
    "minerals": minerals,
    "carbs": carbs,
    "lipids": lipids,
    "proteins": proteins,
  };

  factory Food.fromJson(Map map) {
    return Food(
      mass: map["mass"],
      additional_units: map["additional_units"],
      price: map["price"],
      water: map["water"],
      total_kcal: map["total_kcal"],
      salt: map["salt"],
      choline: map["choline"],
      oxalates: map["oxalates"],
      vitamins: map["vitamins"],
      minerals: map["minerals"],
      carbs: map["carbs"],
      lipids: map["lipids"],
      proteins: map["proteins"],
    );
  }

  ///all the values are relative to that mass (in grams)
  double mass;

  ///Key = unit name (e.g. 'medium egg')
  ///Value = unit_to_gram_coef (mass_in_custom_unit * unit_to_gram_coef = mass_in_grams)
  Map<String, double>? additional_units;

  ///In €
  Interval? price;

  Interval? water;

  ///If this is set, it is preferred over the calculation using
  Interval? total_kcal;
  Interval? salt;

  Quantity? choline;

  ///Plant toxin
  Interval? oxalates;

  Vitamins vitamins;
  Minerals minerals;
  Carbs carbs;
  Lipids lipids;
  Proteins proteins;

  Interval? get_kcal() {
    if (total_kcal != null) {
      return total_kcal;
    }

    return Interval.add(
      carbs.get_kcal(),
      Interval.add(lipids.get_kcal(), proteins.get_kcal()),
    );
  }

  Food for_mass(double new_mass) {
    double coef = new_mass / mass;

    return Food(
      mass: new_mass,
      additional_units: additional_units,
      price: Interval.times_scalar(price, coef),
      water: Interval.times_scalar(water, coef),
      total_kcal: Interval.times_scalar(total_kcal, coef),
      salt: Interval.times_scalar(salt, coef),
      choline: Quantity.times_scalar(choline, coef),
      oxalates: Interval.times_scalar(oxalates, coef),
      vitamins: vitamins.times_scalar(coef),
      minerals: minerals.times_scalar(coef),
      carbs: carbs.times_scalar(coef),
      lipids: lipids.times_scalar(coef),
      proteins: proteins.times_scalar(coef),
    );
  }

  Food add(Food other) {
    return Food(
      mass: mass + other.mass,
      additional_units: additional_units,
      price: Interval.add(price, other.price),
      water: Interval.add(water, other.water),
      total_kcal: Interval.add(total_kcal, other.total_kcal),
      salt: Interval.add(salt, other.salt),
      choline: Quantity.add(choline, other.choline),
      oxalates: Interval.add(oxalates, other.oxalates),
      vitamins: vitamins.add(other.vitamins),
      minerals: minerals.add(other.minerals),
      carbs: carbs.add(other.carbs),
      lipids: lipids.add(other.lipids),
      proteins: proteins.add(other.proteins),
    );
  }
}

class FoodWithName {
  FoodWithName({
    required this.food,
    required this.name,
    required this.preferredUnit,
  });

  final Food food;
  final String name;
  final String preferredUnit;
}
