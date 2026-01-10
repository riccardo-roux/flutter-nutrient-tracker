import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/quantity_widget.dart';
import 'package:flutter_nutrient_tracker/quantity.dart';

class IntervalWidget extends StatefulWidget {
  const IntervalWidget({
    super.key,
    this.name,
    this.interval,
    required this.unit,
    this.rdiTarget,
  });

  final String? name;
  final Interval? interval;
  final String unit;
  final Interval? rdiTarget;

  @override
  State<IntervalWidget> createState() => _IntervalWidgetState();
}

class _IntervalWidgetState extends State<IntervalWidget> {
  @override
  Widget build(BuildContext context) {
    return QuantityWidget(
      name: widget.name,
      quantity: widget.interval == null
          ? null
          : Quantity(widget.interval!, null),
      unit: widget.unit,
      rdiTarget: widget.rdiTarget == null
          ? null
          : Quantity(widget.rdiTarget!, null),
    );
  }
}
