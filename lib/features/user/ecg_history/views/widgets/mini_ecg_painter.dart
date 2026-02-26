import 'package:flutter/material.dart';

class MiniEcgPainter extends CustomPainter {
  final List<double>? ecgValues;
  final bool isWarning;

  MiniEcgPainter({
    this.ecgValues,
    required this.isWarning,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final gridPaint = Paint()
      ..color = Colors.grey.withOpacity(0.08)
      ..strokeWidth = 0.6;

    const gridStep = 10.0;
    for (double x = 0; x <= size.width; x += gridStep) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y <= size.height; y += gridStep) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }
    final baseLinePaint = Paint()
      ..color = Colors.grey.withOpacity(0.30)
      ..strokeWidth = 1.0;

    canvas.drawLine(
      Offset(0, size.height * 0.5),
      Offset(size.width, size.height * 0.5),
      baseLinePaint,
    );

    final paint = Paint()
      ..color = isWarning ? Colors.red[700]! : const Color(0xFF00C853)
      ..strokeWidth = isWarning ? 3.4 : 2.4
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke
      ..isAntiAlias = true;

    final path = Path();

    if (ecgValues != null && ecgValues!.length >= 3) {
      _drawRealEcg(path, size, paint);
    } else {
      _drawSimpleLine(path, size, paint);
    }

    canvas.drawPath(path, paint);
  }

  void _drawRealEcg(Path path, Size size, Paint paint) {
    final values = ecgValues!;
    final n = values.length;

    const double fixedMin = -1.4;
    const double fixedMax = 2.4;
    const double range = fixedMax - fixedMin;

    final scaleY = (size.height * 0.92) / range;

    final zeroY = size.height * 0.50;

    final stepX = size.width / (n - 1).clamp(1.0, double.infinity);

    double y = zeroY - (values[0] - fixedMin) * scaleY;
    path.moveTo(0, y.clamp(4.0, size.height - 4.0));

    for (int i = 1; i < n; i++) {
      final x = i * stepX;
      y = zeroY - (values[i] - fixedMin) * scaleY;
      path.lineTo(x, y.clamp(4.0, size.height - 4.0));
    }
  }

  void _drawSimpleLine(Path path, Size size, Paint paint) {
    path.moveTo(0, size.height * 0.5);
    path.lineTo(size.width, size.height * 0.5);
  }

  @override
  bool shouldRepaint(covariant MiniEcgPainter oldDelegate) {
    return oldDelegate.ecgValues != ecgValues ||
        oldDelegate.isWarning != isWarning;
  }
}
