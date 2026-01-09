import 'package:flutter_nutrient_tracker/quantity.dart';

enum AbsorptionData {
  ///in animal-based foods
  retinol,

  ///in plant-based foods
  betaCarotene,

  ///in plant-based foods
  d2,

  ///in animal-based foods
  d3,
  e,
  k1,
  animalK2,
  plantK2,
  c,
  animalFolate,
  plantFolate,
  b12,
  b5,
  animalB7,
  plantB7,
  animalCalcium,
  plantCalcium,
  hemeIron,
  nonHemeIron,
  animalMagnesium,
  plantMagnesium,
  animalZinc,
  plantZinc,
  animalPhosphorus,
  plantPhosphorus,
  animalSelenium,
  plantSelenium,
  animalCopper,
  plantCopper,
  chromium,
  animalIodine,
  plantIodine,
}

Interval getDefaultAbsorption(AbsorptionData data) {
  switch (data) {
    case .retinol:
      return Interval.exact(0.8, 0);
    case .betaCarotene:
      return Interval(0.1, 0.9);
    case .hemeIron:
      return Interval(0.15, 0.35);
    case .nonHemeIron:
      return Interval(0.02, 0.1);
    case .animalZinc:
      return Interval(0.2, 0.6);
    case .plantZinc:
      return Interval(0.15, 0.4);
    case .animalCalcium:
      return Interval(0.3, 0.4);
    case .plantCalcium:
      return Interval(0.1, 0.2);
    case .animalMagnesium:
      return Interval(0.3, 0.5);
    case .plantMagnesium:
      return Interval(0.4, 0.6);
    case .animalPhosphorus:
      return Interval(0.5, 0.8);
    case .plantPhosphorus:
      return Interval(0.3, 0.5);
    case .animalSelenium:
      return Interval(0.5, 1);
    case .plantSelenium:
      return Interval(0.5, 0.9);
    case .d2:
      return Interval.exact(0.5, 0);
    case .d3:
      return Interval(0.5, 0.8);
    case .e:
      return Interval(0.1, 0.8);
    case .k1:
      return Interval(0.5, 0.8);
    case .animalK2:
      return Interval(0.5, 0.8);
    case .plantK2:
      return Interval.exact(0.5, 0);
    case .c:
      return Interval.exact(0.98, 0);
    case .b12:
      return Interval.exact(0.5, 0);
    case .b5:
      return Interval(0.5, 1);
    case .animalB7:
      return Interval(0.9, 1);
    case .plantB7:
      return Interval(0.8, 0.9);
    case .animalFolate:
      return Interval(0.8, 0.9);
    case .plantFolate:
      return Interval(0.5, 0.6);
    case .animalCopper:
      return Interval(0.55, 0.75);
    case .plantCopper:
      return Interval(0.5, 0.75);
    case .chromium:
      return Interval(0.005, 0.02);
    case .animalIodine:
      return Interval.exact(0.97, 0);
    case .plantIodine:
      return Interval.exact(0.9, 0);
  }
}
