import 'package:flutter/material.dart';

class PatternCircle extends StatelessWidget {
  final double size;
  final Color lineColor;
  final Color backgroundColor;

  const PatternCircle({
    required this.size,
    this.lineColor = Colors.transparent,
    this.backgroundColor = const Color(0xffFC2244),
  });

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _PatternCirclePainter(lineColor, backgroundColor),
    );
  }
}

class _PatternCirclePainter extends CustomPainter {
  final Color lineColor;
  final Color backgroundColor;

  _PatternCirclePainter(this.lineColor, this.backgroundColor);

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    //main circle
    final Paint circlePaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, circlePaint);

    //cut inside
    final Path clipPath = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    canvas.clipPath(clipPath);

    //drwing the lines
    final Paint linePaint = Paint()
      ..color = lineColor.withOpacity(1)
      ..strokeWidth = 5;


    for (double x = 0 ; x < size.width * 3; x += 8) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x , size.height),
        linePaint,
      );
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}
