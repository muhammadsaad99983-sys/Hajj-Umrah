import 'package:flutter/material.dart';

/// Draws a large, stylised Kaaba (black cube, gold kiswah band, gold door).
class KaabaPainter extends CustomPainter {
  const KaabaPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Soft ground shadow
    final shadow = Paint()
      ..color = const Color(0x66000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 14);
    canvas.drawOval(
      Rect.fromLTWH(w * 0.10, h * 0.86, w * 0.80, h * 0.08),
      shadow,
    );

    final left = w * 0.14;
    final right = w * 0.84;
    final top = h * 0.24;
    final bottom = h * 0.88;

    // Top face (gives the cube a 3D look)
    final topFace = Path()
      ..moveTo(left, top)
      ..lineTo(left + w * 0.10, top - h * 0.08)
      ..lineTo(right + w * 0.10, top - h * 0.08)
      ..lineTo(right, top)
      ..close();
    canvas.drawPath(topFace, Paint()..color = const Color(0xFF3A3A3A));

    // Right side face
    final sideFace = Path()
      ..moveTo(right, top)
      ..lineTo(right + w * 0.10, top - h * 0.08)
      ..lineTo(right + w * 0.10, bottom - h * 0.08)
      ..lineTo(right, bottom)
      ..close();
    canvas.drawPath(sideFace, Paint()..color = const Color(0xFF0F0F0F));

    // Front face with black gradient
    final front = Rect.fromLTRB(left, top, right, bottom);
    canvas.drawRect(
      front,
      Paint()
        ..shader = const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1E1E1E), Color(0xFF070707)],
        ).createShader(front),
    );

    // Gold kiswah band across the top
    final bandTop = top + h * 0.03;
    final bandBottom = top + h * 0.14;
    final band = Rect.fromLTRB(left, bandTop, right, bandBottom);
    canvas.drawRect(band, Paint()..color = const Color(0xFFC9A227));
    canvas.drawRect(
      band.deflate(6),
      Paint()
        ..color = const Color(0xFF8A6D1A)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );
    final dotPaint = Paint()..color = const Color(0xFF5C4610);
    final midY = (bandTop + bandBottom) / 2;
    for (double x = left + 12; x < right - 6; x += 18) {
      canvas.drawCircle(Offset(x, midY), 2.4, dotPaint);
    }

    // Gold door on the front
    final door = Rect.fromLTRB(w * 0.54, h * 0.48, w * 0.72, h * 0.80);
    canvas.drawRect(door, Paint()..color = const Color(0xFFB8860B));
    final panel = Paint()
      ..color = const Color(0xFFE6C45A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(door.deflate(8), panel);
    canvas.drawLine(
      Offset(door.center.dx, door.top + 8),
      Offset(door.center.dx, door.bottom - 8),
      panel,
    );
    canvas.drawCircle(
      Offset(door.right - 14, door.center.dy),
      4,
      Paint()..color = const Color(0xFFFFE08A),
    );

    // Golden outline of the front face
    canvas.drawRect(
      front,
      Paint()
        ..color = const Color(0xFFC9A227)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(covariant KaabaPainter oldDelegate) => false;
}
