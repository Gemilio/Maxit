import 'package:flutter/material.dart';

const kOrange = Color(0xFFFF6600);

class AKIcon extends StatelessWidget {
  final double size;
  final Color color;
  const AKIcon({super.key, this.size = 28, this.color = kOrange});

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size(size, size), painter: _AKPainter(color: color));
}

class _AKPainter extends CustomPainter {
  final Color color;
  _AKPainter({required this.color});

  @override
  void paint(Canvas canvas, Size s) {
    final p = Paint()
      ..color = color
      ..strokeWidth = s.width * 0.12
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Flèche ↗
    canvas.drawLine(Offset(0, s.height * 0.55), Offset(s.width * 0.5, s.height * 0.05), p);
    canvas.drawLine(Offset(s.width * 0.5, s.height * 0.05), Offset(s.width * 0.5, s.height * 0.35), p);
    canvas.drawLine(Offset(s.width * 0.5, s.height * 0.05), Offset(s.width * 0.22, s.height * 0.05), p);
    // Flèche ↙
    canvas.drawLine(Offset(s.width, s.height * 0.45), Offset(s.width * 0.5, s.height * 0.95), p);
    canvas.drawLine(Offset(s.width * 0.5, s.height * 0.95), Offset(s.width * 0.5, s.height * 0.65), p);
    canvas.drawLine(Offset(s.width * 0.5, s.height * 0.95), Offset(s.width * 0.78, s.height * 0.95), p);
  }

  @override
  bool shouldRepaint(covariant CustomPainter old) => false;
}
