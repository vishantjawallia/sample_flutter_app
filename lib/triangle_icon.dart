import 'package:flutter/material.dart';

/// A custom widget that draws a triangle (arrow) icon using CustomPaint.
/// [direction] can be used to rotate the arrow (0 = down, 1 = right, 2 = up, 3 = left).
class TriangleIcon extends StatelessWidget {
  final double size;
  final Color color;
  final int direction; // 0: down, 1: right, 2: up, 3: left

  const TriangleIcon({
    Key? key,
    this.size = 16.3,
    this.color = Colors.black,
    this.direction = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Transform.rotate(
      angle: direction * (3.1415926535 / 2),
      child: CustomPaint(
        size: Size.square(size),
        painter: _TrianglePainter(color: color),
      ),
    );
  }
}

class _TrianglePainter extends CustomPainter {
  final Color color;

  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final path = Path();
    // Make the base of the triangle wider (closer to the full width)
    // We'll inset the top points slightly to make the base more prominent
    const double baseInset = 1.5; // 10% inset from each side for the top points
    final double leftX = size.width * baseInset;
    final double rightX = size.width * (1 - baseInset);

    path.moveTo(size.width / 2, size.height); // Bottom center (base)
    path.lineTo(leftX, 0); // Top left (inset)
    path.lineTo(rightX, 0); // Top right (inset)
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_TrianglePainter oldDelegate) {
    return oldDelegate.color != color;
  }
}
