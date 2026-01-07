import 'package:flutter_nutrient_tracker/quantity.dart';

class Proteins {
  Proteins({
    this.total,
    this.cystine,
    this.histidine,
    this.isoleucine,
    this.leucine,
    this.lysine,
    this.methionine,
    this.phenylalanine,
    this.threonine,
    this.tryptophan,
    this.tyrosine,
    this.valine,
  });

  static const double CALORIES_PER_G = 4;

  QuantityWithAbsorption? total;

  Quantity? cystine;
  Quantity? histidine;
  Quantity? isoleucine;
  Quantity? leucine;
  Quantity? lysine;
  Quantity? methionine;
  Quantity? phenylalanine;
  Quantity? threonine;
  Quantity? tryptophan;
  Quantity? tyrosine;
  Quantity? valine;

  Quantity? get_kcal(double grams) {
    return total?.raw_value.times_scalar(CALORIES_PER_G * grams / 1000);
  }
}
