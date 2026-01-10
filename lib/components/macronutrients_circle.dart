import 'package:flutter/material.dart';

const PI = 3.1415926535;

class MacronutrientsCircle extends StatefulWidget {
  const MacronutrientsCircle({
    super.key,
    required this.proteinProportion,
    required this.netCarbsProportion,
    required this.fatProportion,
  });

  final double proteinProportion;
  final double netCarbsProportion;
  final double fatProportion;

  @override
  State<MacronutrientsCircle> createState() => _MacronutrientsCircleState();
}

class _MacronutrientsCircleState extends State<MacronutrientsCircle> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomPaint(
            size: Size(200, 200),
            painter: MacronutrientsCirclePainter(
              proportions: [
                widget.proteinProportion,
                widget.netCarbsProportion,
                widget.fatProportion,
              ],
            ),
          ),
          SizedBox(width: 20),
          Column(
            children: [
              Text(
                "Proteins : ${(widget.proteinProportion * 100).toStringAsFixed(2)}%",
                style: TextStyle(color: Colors.green),
              ),
              Text(
                "Net carbs : ${(widget.netCarbsProportion * 100).toStringAsFixed(2)}%",
                style: TextStyle(color: Colors.blue),
              ),
              Text(
                "Fat : ${(widget.fatProportion * 100).toStringAsFixed(2)}%",
                style: TextStyle(color: Colors.red),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MacronutrientsCirclePainter extends CustomPainter {
  const MacronutrientsCirclePainter({required this.proportions});

  ///Protein - green
  ///Net carbs - blue
  ///Fat - red
  final List<double> proportions;

  static const colors = [Colors.green, Colors.blue, Colors.red];

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..style = .fill;

    Offset center = Offset(size.width / 2, size.height / 2);

    double offset = -PI / 2;

    for (int i = 0; i < 3; i++) {
      paint.color = colors[i];
      final length = 2 * PI * proportions[i];

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: size.width / 2),
        offset,
        length,
        true,
        paint,
      );

      offset += length;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
