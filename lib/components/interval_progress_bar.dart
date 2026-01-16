import 'package:flutter/material.dart' hide Interval;
import 'package:flutter_nutrient_tracker/quantity.dart';
import 'dart:math' as math;

class IntervalProgressBar extends StatefulWidget {
  const IntervalProgressBar({
    super.key,
    required this.value,
    this.constraints = const Interval(0, double.infinity),
  });

  final Interval value;

  ///0 for minimum if no minimum
  ///double.infinity for maximum if no maximum
  final Interval constraints;

  @override
  State<IntervalProgressBar> createState() => _IntervalProgressBarState();
}

class _IntervalProgressBarState extends State<IntervalProgressBar> {
  static const notHighEnoughMinColor = Colors.grey;
  static final notHighEnoughMaxColor = Colors.grey.shade700;
  static const okMinColor = Colors.green;
  static final okMaxColor = Colors.green.shade900;
  static const tooHighMinColor = Colors.red;
  static final tooHighMaxColor = Colors.red.shade900;

  @override
  Widget build(BuildContext context) {
    if (widget.constraints.min == 0 && widget.constraints.max.isInfinite) {
      return SizedBox.shrink();
    }

    final value = widget.value;
    final constraints = widget.constraints;

    Color maxColor;

    if (value.max < constraints.min) {
      maxColor = notHighEnoughMaxColor;
    } else if (value.max < constraints.max) {
      maxColor = okMaxColor;
    } else {
      maxColor = tooHighMaxColor;
    }

    Color minColor;

    if (value.min < constraints.min) {
      minColor = notHighEnoughMinColor;
    } else if (value.min < constraints.max) {
      minColor = okMinColor;
    } else {
      minColor = tooHighMinColor;
    }

    final refMax = constraints.max.isInfinite
        ? constraints.min * 1.3
        : constraints.max * 1.3;

    final double maxProportion = math.min(value.max / refMax, 1);

    final double minProportion = math.min(value.min / refMax, 1);

    List<double> delimiters = List.empty(growable: true);

    delimiters.add(math.min(constraints.min / refMax, 1));

    if (constraints.max.isFinite) {
      delimiters.add(math.min(constraints.max / refMax, 1));
    }

    final percentToDisplay =
        constraints.min == 0 || value.max >= constraints.max
        ? constraints.max
        : constraints.min;

    final textToDisplay = constraints.min == 0 || value.max >= constraints.max
        ? "% of TUL"
        : "% of RDI";

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: CustomPaint(
              painter: IntervalProgressBarCustomPainter(
                value: value,
                minColor: minColor,
                maxColor: maxColor,
                minProportion: minProportion,
                maxProportion: maxProportion,
                delimiters: delimiters,
              ),
              size: Size(double.infinity, 20),
            ),
          ),
        ),

        RichText(
          text: TextSpan(
            children:
                Interval.times_scalar(
                  widget.value,
                  100 / percentToDisplay,
                )!.toTextSpans(minColor: minColor, maxColor: maxColor) +
                [TextSpan(text: textToDisplay)],
          ),
        ),
      ],
    );
  }
}

class IntervalProgressBarCustomPainter extends CustomPainter {
  const IntervalProgressBarCustomPainter({
    required this.value,
    required this.minColor,
    required this.maxColor,
    required this.minProportion,
    required this.maxProportion,
    required this.delimiters,
  });

  final Interval value;

  final Color minColor;
  final Color maxColor;
  final double minProportion;
  final double maxProportion;

  ///proportions
  final List<double> delimiters;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.style = .stroke;
    paint.strokeWidth = 2;
    paint.color = Colors.black;

    Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);

    canvas.drawRect(rect, paint);

    rect = rect.deflate(paint.strokeWidth);

    //Draw max filling
    paint.style = .fill;
    paint.color = maxColor;

    canvas.drawRect(
      Rect.fromLTWH(
        rect.left,
        rect.top,
        rect.width * maxProportion,
        rect.height,
      ),
      paint,
    );

    //Draw min filling
    paint.color = minColor;

    canvas.drawRect(
      Rect.fromLTWH(
        rect.left,
        rect.top,
        rect.width * minProportion,
        rect.height,
      ),
      paint,
    );

    //Draw min and max constraints
    paint.color = Colors.black;

    for (int i = 0; i < delimiters.length; i++) {
      canvas.drawLine(
        Offset(delimiters[i] * rect.width, 0),
        Offset(delimiters[i] * rect.width, size.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
