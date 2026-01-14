import 'dart:math';

import 'package:flutter_nutrient_tracker/quantity.dart';

final random = Random.secure();

Interval randomInterval() {
  final min = random.nextDouble() * (random.nextInt(300) + 1);
  final max = min + random.nextDouble() * (random.nextInt(300) + 1);

  return Interval(min, max);
}

Interval randomAbsorption() {
  final min = random.nextDouble();
  final max = min + random.nextDouble();
  final total = min + max;

  return Interval(min / total, max / total);
}

Quantity randomQuantity() {
  return Quantity(randomInterval(), randomAbsorption());
}

void main() {
  for (int i = 0; i < 100; i++) {
    final q1 = randomQuantity();
    final q2 = randomQuantity();

    final som = Quantity.add(q1, q2)!;

    final manual_value_som = Interval.add(q1.value, q2.value)!;
    final manual_absorbed_som = Interval.add(q1.absorbed(), q2.absorbed())!;

    assert(
      som.value.min == manual_value_som.min &&
          som.value.max == manual_value_som.max,
    );

    print(
      "${som.absorbed()!.min} ?= ${manual_absorbed_som.min} ------- ${som.absorbed()!.max} ?= ${manual_absorbed_som.max}",
    );

    assert(
      som.absorbed()!.min == manual_absorbed_som.min &&
          som.absorbed()!.max == manual_absorbed_som.max,
    );
  }
}
