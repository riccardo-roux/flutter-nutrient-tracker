import 'dart:core';

const double CALORIES_PER_G_OF_CARB = 4;
const double CALORIES_PER_G_OF_PROTEIN = 4;
const double CALORIES_PER_G_OF_FAT = 9;

class Food {
  Food({
    this.price_per_kg,
    required this.carbs,
    required this.lipids,
    required this.proteins,
    required this.vitamins,
    required this.minerals,
  });

  ///In €
  double? price_per_kg;
  Carbs carbs;
  Lipids lipids;
  Proteins proteins;
  Vitamins vitamins;
  Minerals minerals;
}

class Carbs {
  Carbs({
    this.total_carbs_per_kg,
    this.net_carbs_per_kg,
    this.fibers_per_kg,
    this.starches_per_kg,
    this.sugars_per_kg,
    this.added_sugars_per_kg,
  });

  double? total_carbs_per_kg;
  double? net_carbs_per_kg;
  double? fibers_per_kg;
  double? starches_per_kg;
  double? sugars_per_kg;
  double? added_sugars_per_kg;
}

class Lipids {
  Lipids({
    this.cholesterol_per_kg,
    this.saturated_per_kg,
    this.monounsaturated_per_kg,
    this.polyunsaturated_per_kg,
    this.omega3_per_kg,
    this.omega6_per_kg,
    this.trans_fat_per_kg,
  });

  double? cholesterol_per_kg;
  double? saturated_per_kg;
  double? monounsaturated_per_kg;
  double? polyunsaturated_per_kg;
  double? omega3_per_kg;
  double? omega6_per_kg;
  double? trans_fat_per_kg;
}

class Proteins {
  Proteins();

  double? cystine;
  double? histidine;
  double? isoleucine;
  double? leucine;
  double? lysine;
  double? methionine;
  double? phenylalanine;
  double? threonine;
}

class Vitamins {
  Vitamins();
}

class Minerals {
  Minerals();
}
