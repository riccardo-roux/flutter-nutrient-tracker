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
    if (widget.quantity == null) return SizedBox.shrink();

    Quantity new_quantity = widget.quantity!;
    String unit = widget.unit;

    if (new_quantity.value.min < 1 && unit == "mg") {
      new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
      unit = "μg";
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
          Text("${new_quantity.value.toString()}$unit"),

          if (new_quantity.absorbed() != null)
            Text(
              "Absorbed : ${new_quantity.absorbed().toString()}$unit (${Interval.times_scalar(new_quantity.absorption, 100)}%)",
            ),
        ],
      ),
    );
  }
}
