class Quantity {
  const Quantity(this.min, this.max);

  const Quantity.exact(double value) : this(value, value);

  final double min;
  final double max;

  Quantity add(Quantity other) {
    return Quantity(this.min + other.min, this.max + other.max);
  }

  Quantity sub(Quantity other) {
    return Quantity(this.min - other.min, this.max - other.max);
  }

  Quantity times_scalar(double coef) {
    return Quantity(this.min * coef, this.max * coef);
  }

  double average() {
    return (min + max) / 2;
  }
}

class QuantityWithAbsorption {
  const QuantityWithAbsorption(this.raw_value, this.absorption);

  const QuantityWithAbsorption.raw(Quantity raw_value) : this(raw_value, null);

  final Quantity raw_value;
  final Quantity? absorption;
}
