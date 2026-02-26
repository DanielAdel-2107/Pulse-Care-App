import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:pulse_care/core/utilies/colors/app_colors.dart';

class EcgPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = AppColors.gridColor
      ..strokeWidth = 0.6;

    final wavePaint = Paint()
      ..color = AppColors.waveColor
      ..strokeWidth = 2.8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    // رسم الجريد
    _drawGrid(canvas, size, gridPaint);

    // رسم الموجة
    final path = Path();
    double x = 0;
    const double dx = 1.8;
    final random = math.Random(42);

    path.moveTo(0, size.height * 0.5);

    while (x < size.width) {
      final p = (math.sin(x * 0.08) * 3 + random.nextDouble() * 1.2 - 0.6) * 7;
      x += dx * 8;
      path.lineTo(x, size.height * 0.5 - p);

      x += dx * 4;
      path.lineTo(x, size.height * 0.5);

      final q = -4 - random.nextDouble() * 3;
      x += dx * 3;
      path.lineTo(x, size.height * 0.5 - q);

      final r = 22 + random.nextDouble() * 6;
      x += dx * 6;
      path.lineTo(x, size.height * 0.5 - r);

      final s = -9 - random.nextDouble() * 4;
      x += dx * 4;
      path.lineTo(x, size.height * 0.5 - s);

      final t = (math.sin(x * 0.04) * 9 + 5) * 2.2;
      x += dx * 14;
      path.lineTo(x, size.height * 0.5 - t);

      x += dx * 18;
      path.lineTo(x, size.height * 0.5);
    }

    canvas.drawPath(path, wavePaint);
  }

  void _drawGrid(Canvas canvas, Size size, Paint paint) {
    for (double y = 0; y <= size.height; y += size.height / 12) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), paint);
    }
    for (double x = 0; x <= size.width; x += size.width / 25) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
