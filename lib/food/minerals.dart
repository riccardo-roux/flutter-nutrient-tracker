import 'package:flutter_nutrient_tracker/quantity.dart';

const NON_HEME_IRON_ABSORPTION = Interval(2, 20);
const HEME_IRON_ABSORPTION = Interval(15, 35);

///Everything is in mg
class Minerals {
  Minerals({
    this.calcium,
    this.copper,
    this.iron,
    this.iodine,
    this.magnesium,
    this.manganese,
    this.phosphorus,
    this.potassium,
    this.selenium,
    this.sodium,
    this.zinc,
  });

  Quantity? calcium;
  Quantity? copper;
  Quantity? iron;
  Quantity? iodine;
  Quantity? magnesium;
  Quantity? manganese;
  Quantity? phosphorus;
  Quantity? potassium;
  Quantity? selenium;
  Quantity? sodium;
  Quantity? zinc;

  Minerals times_scalar(double coef) {
    return Minerals(
      calcium: Quantity.times_scalar(calcium, coef),
      copper: Quantity.times_scalar(copper, coef),
      iron: Quantity.times_scalar(iron, coef),
      iodine: Quantity.times_scalar(iodine, coef),
      magnesium: Quantity.times_scalar(magnesium, coef),
      manganese: Quantity.times_scalar(manganese, coef),
      phosphorus: Quantity.times_scalar(phosphorus, coef),
      potassium: Quantity.times_scalar(potassium, coef),
      selenium: Quantity.times_scalar(selenium, coef),
      sodium: Quantity.times_scalar(sodium, coef),
      zinc: Quantity.times_scalar(zinc, coef),
    );
  }

  Minerals add(Minerals other) {
    return Minerals(
      calcium: Quantity.add(calcium, other.calcium),
      copper: Quantity.add(copper, other.copper),
      iron: Quantity.add(iron, other.iron),
      iodine: Quantity.add(iodine, other.iodine),
      magnesium: Quantity.add(magnesium, other.magnesium),
      manganese: Quantity.add(manganese, other.manganese),
      phosphorus: Quantity.add(phosphorus, other.phosphorus),
      potassium: Quantity.add(potassium, other.potassium),
      selenium: Quantity.add(selenium, other.selenium),
      sodium: Quantity.add(sodium, other.sodium),
      zinc: Quantity.add(zinc, other.zinc),
    );
  }
}
