import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/components/interval_progress_bar.dart';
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
    List<TextSpan> quantityText;

    if (widget.quantity == null) {
      quantityText = [
        TextSpan(
          text: "? ${widget.unit}",
          style: TextStyle(color: Colors.grey),
        ),
      ];
    } else {
      quantityText = [
        TextSpan(text: widget.quantity!.value.toStringUnit(widget.unit)),
      ];
    }

    if (widget.rdiTarget != null) {
      final rdi = widget.rdiTarget!.value.min;
      final tul = widget.rdiTarget!.value.max;

      if (rdi == 0 && tul.isInfinite) {
      } else if (rdi == 0) {
        quantityText.add(
          TextSpan(
            text: " (max = ${Interval.exact(tul).toStringUnit(widget.unit)})",
            style: TextStyle(
              color: widget.quantity == null ? Colors.grey : null,
            ),
          ),
        );
      } else if (tul.isInfinite) {
        quantityText.add(
          TextSpan(
            text: " (min = ${Interval.exact(rdi).toStringUnit(widget.unit)})",
            style: TextStyle(
              color: widget.quantity == null ? Colors.grey : null,
            ),
          ),
        );
      } else {
        quantityText.add(
          TextSpan(
            text:
                " (bounds = ${widget.rdiTarget!.value.toStringUnit(widget.unit)})",
            style: TextStyle(
              color: widget.quantity == null ? Colors.grey : null,
            ),
          ),
        );
      }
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
          if (widget.name == null) SizedBox(height: 5),
          RichText(text: TextSpan(children: quantityText)),
          SizedBox(height: 5),

          if (widget.quantity != null)
            IntervalProgressBar(
              value: widget.quantity!.value,
              constraints:
                  widget.rdiTarget?.value ?? Interval(0, double.infinity),
            ),

          if (widget.quantity?.absorbed() != null)
            Text(
              "Absorbed : ${widget.quantity!.absorbed()!.toStringUnit(widget.unit)} (${Interval.times_scalar(widget.quantity!.absorption, 100)}%)",
            ),
        ],
      ),
    );
  }
}
