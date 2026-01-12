import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/quantity.dart';

class QuantityWidget extends StatefulWidget {
  const QuantityWidget({
    super.key,
    this.name,
    this.quantity,
    required this.unit,
    this.rdiTarget,
  });

  final String? name;
  final Quantity? quantity;
  final String unit;
  final Quantity? rdiTarget;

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

    Text? rdiPercentageWidget;
    Text? tulPercentageWidget;

    if (widget.rdiTarget == null) {
      rdiPercentageWidget = null;
    } else if (widget.quantity == null) {
      rdiPercentageWidget = Text(
        "? % of the RDI",
        style: TextStyle(color: Colors.grey),
      );
    } else {
      final rdiPercentage = Interval.times_scalar(
        widget.quantity!.value,
        100 / widget.rdiTarget!.value.min,
      )!;

      if (widget.rdiTarget!.value.min > 0) {
        final rdiMinColor = rdiPercentage.min >= 100 ? Colors.green : null;
        final rdiMaxColor = rdiPercentage.max >= 100 ? Colors.green : null;

        rdiPercentageWidget = Text.rich(
          TextSpan(
            children:
                rdiPercentage.toTextSpans(
                  minColor: rdiMinColor,
                  maxColor: rdiMaxColor,
                ) +
                [TextSpan(text: " % of the RDI")],
          ),
        );
      }

      if (widget.rdiTarget!.value.max < double.infinity) {
        final tulPercentage = Interval.times_scalar(
          widget.quantity!.value,
          100 / widget.rdiTarget!.value.max,
        )!;

        final tulMinColor = tulPercentage.min >= 100
            ? Colors.red
            : widget.rdiTarget?.value.min == 0
            ? Colors.green
            : null;
        final tulMaxColor = tulPercentage.max >= 100
            ? Colors.red
            : widget.rdiTarget?.value.min == 0
            ? Colors.green
            : null;

        tulPercentageWidget = Text.rich(
          TextSpan(
            children:
                tulPercentage.toTextSpans(
                  minColor: tulMinColor,
                  maxColor: tulMaxColor,
                ) +
                [TextSpan(text: " % of the TUL")],
          ),
        );
      }
    }

    if (new_quantity.value.max < 1 && unit == "g") {
      new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
      unit = "mg";

      if (new_quantity.value.max < 1) {
        new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
        unit = "μg";

        if (new_quantity.value.max < 1) {
          new_quantity = Quantity.times_scalar(new_quantity, 1000)!;
          unit = "ng";
        }
      }
    }

    if (widget.quantity == null) {
      quantity_widget = Text("? $unit", style: TextStyle(color: Colors.grey));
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

          if (rdiPercentageWidget != null) rdiPercentageWidget,

          if (tulPercentageWidget != null) tulPercentageWidget,

          if (new_quantity.absorbed() != null)
            Text(
              "Absorbed : ${new_quantity.absorbed().toString()}$unit (${Interval.times_scalar(new_quantity.absorption, 100)}%)",
            ),
        ],
      ),
    );
  }
}
