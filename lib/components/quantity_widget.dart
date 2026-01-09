import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/quantity.dart';

class QuantityWidget extends StatefulWidget {
  const QuantityWidget({
    super.key,
    this.name,
    this.quantity,
    required this.unit,
  });

  final String? name;
  final Quantity? quantity;
  final String unit;

  @override
  State<QuantityWidget> createState() => _QuantityWidgetState();
}

class _QuantityWidgetState extends State<QuantityWidget> {
  @override
  Widget build(BuildContext context) {
    Widget quantity_widget;

    Quantity new_quantity =
        widget.quantity ?? Quantity.exact_value(double.infinity, null, 0);
    String unit = widget.unit;

    if (new_quantity.value.min < 1 && unit == "g") {
      new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
      unit = "mg";

      if (new_quantity.value.min < 1) {
        new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
        unit = "μg";

        if (new_quantity.value.min < 1) {
          new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
          unit = "ng";
        }
      }
    }

    if (widget.quantity == null) {
      quantity_widget = Text("? $unit", style: TextStyle(color: Colors.red));
    } else {
      quantity_widget = Text("${new_quantity.value.toString()} $unit");
    }

    return Container(
      decoration: BoxDecoration(
        border: BoxBorder.all(color: Colors.white, width: 0.4),
      ),
      width: double.infinity,
      child: Column(
        children: [
          if (widget.name != null)
            Text(widget.name!, style: TextStyle(fontWeight: FontWeight.bold)),
          quantity_widget,

          if (new_quantity.absorbed() != null)
            Text(
              "Absorbed : ${new_quantity.absorbed().toString()}$unit (${Interval.times_scalar(new_quantity.absorption, 100)}%)",
            ),
        ],
      ),
    );
  }
}
