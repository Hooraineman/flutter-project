import 'package:flutter/material.dart';
import 'package:stitchflow/core/theme/app_theme.dart';

// ---------- Logo ----------
class LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.scale(size.width / 64);
    final p = Paint()
      ..color = C.sd
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final path = Path()
      ..moveTo(44, 16)
      ..cubicTo(26, 8, 14, 24, 30, 31)
      ..cubicTo(46, 38, 40, 55, 20, 48);
    for (final m in path.computeMetrics()) {
      for (double d = 0; d < m.length; d += 13) {
        canvas.drawPath(m.extractPath(d, d + 7), p);
      }
    }
    canvas.drawLine(const Offset(48, 10), const Offset(34, 24), p..strokeWidth = 3);
    canvas.drawCircle(const Offset(49.5, 8.5), 2.2, Paint()..color = C.sd);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}

