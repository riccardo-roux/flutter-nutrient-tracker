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
  @override
  Widget build(BuildContext context) {
    if (widget.constraints.min == 0 && widget.constraints.max.isInfinite) {
      return SizedBox.shrink();
    }

    return Row(
      children: [
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: CustomPaint(
              painter: IntervalProgressBarCustomPainter(
                widget.value,
                widget.constraints,
              ),
              size: Size(double.infinity, 20),
            ),
          ),
        ),
      ],
    );
  }
}

class IntervalProgressBarCustomPainter extends CustomPainter {
  const IntervalProgressBarCustomPainter(this.value, this.constraints);

  static const notHighEnoughMinColor = Colors.grey;
  static final notHighEnoughMaxColor = Colors.grey.shade700;
  static const okMinColor = Colors.green;
  static final okMaxColor = Colors.green.shade900;
  static const tooHighMinColor = Colors.red;
  static final tooHighMaxColor = Colors.red.shade900;

  final Interval value;

  ///Must NOT have both min = 0 and max = double.infinity simultaneously
  final Interval constraints;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    paint.style = .stroke;
    paint.strokeWidth = 2;
    paint.color = Colors.black;

    Rect rect = Rect.fromLTWH(0, 0, size.width, size.height);

    canvas.drawRect(rect, paint);

    rect = rect.deflate(paint.strokeWidth);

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

    //Draw max filling
    paint.style = .fill;
    paint.color = maxColor;

    final maxProportion = math.min(value.max / refMax, 1);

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

    final minProportion = math.min(value.min / refMax, 1);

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

    canvas.drawLine(
      Offset(math.min(constraints.min / refMax, 1) * rect.width, rect.top),
      Offset(math.min(constraints.min / refMax, 1) * rect.width, rect.height),
      paint,
    );

    if (constraints.max.isFinite) {
      canvas.drawLine(
        Offset(math.min(constraints.max / refMax, 1) * rect.width, rect.top),
        Offset(math.min(constraints.max / refMax, 1) * rect.width, rect.height),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
}
