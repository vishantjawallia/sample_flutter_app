import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:ui' as ui;

class TempleteVmCustomCode0001 extends StatelessWidget {
  const TempleteVmCustomCode0001({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: TempleteVM0001(
          height: 450,
        ),
      ),
    );
  }
}

class TempleteVM0001 extends StatefulWidget {
  const TempleteVM0001({
    super.key,
    this.width,
    this.height,
    this.imgUrl,
  });

  final double? width;
  final double? height;
  final String? imgUrl;

  @override
  State<TempleteVM0001> createState() => _TempleteVM0001State();
}

class _TempleteVM0001State extends State<TempleteVM0001> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        width: 500,
        color: Colors.black,
        child: Row(
          children: [
            Builder(builder: (context) {
              double width2 = 170;
              return SizedBox(
                width: width2,
                height: widget.height ?? 500,
                child: CustomPaint(
                  painter: _ImageShapePainter(image: null, hight: widget.height ?? 500, width: width2),
                  size: Size.copy(Size(width2, widget.height ?? 500)),
                ),
              );
            }),
            const SizedBox(width: 6),
            Builder(builder: (context) {
              double width2 = 180;
              return SizedBox(
                width: width2,
                height: widget.height!,
                child: CustomPaint(
                  painter: _ImageShapePainter2(image: null, width: width2, hight: (widget.height! - 40)),
                  size: Size.copy(Size(width2, widget.height!)),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

// CustomPainter that clips the canvas and draws an image
class _ImageShapePainter extends CustomPainter {
  final ui.Image? image;
  final double width;
  final double hight;

  _ImageShapePainter({required this.image, required this.width, required this.hight});

  @override
  void paint(Canvas canvas, Size size) async {
    if (image == null) {
      staticPaint(canvas, size);
    } else {
      imgPaint(canvas, size);
    }
  }

  void staticPaint(Canvas canvas, Size size) {
    double staticWidth = width * 1.98;
    double staticHeight = hight;

    final paint = Paint()
      ..color = const Color(0xFFC81E8A)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 20); // Top-left corner
    path.lineTo(staticWidth * 0.42, 20); // Top-right point of the shape
    path.lineTo(staticWidth * 0.52, staticHeight); // Bottom-right point
    path.lineTo(0, staticHeight); // Bottom-left corner
    path.close();

    canvas.drawPath(path, paint);
  }

  void imgPaint(Canvas canvas, Size size) {
    // Define the path, same as before
    final path = Path();
    path.moveTo(0, 50); // Top-left corner
    path.lineTo(size.width * 0.35, 50); // Top-right point of the shape
    path.lineTo(size.width * 0.45, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Clip the canvas to the path. Any drawing after this will be confined to the path.
    canvas.clipPath(path);

    // Now, draw the image. We use drawImageRect to make it "cover" the area.
    final paint = Paint()..filterQuality = FilterQuality.high;

    // Define the source rectangle (the entire image)
    final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
    // Define the destination rectangle (the entire canvas area)
    final dst = Rect.fromLTWH(0, 0, size.width, size.height);

    // The canvas.drawImageRect call with BoxFit.cover logic
    canvas.drawImageRect(image!, src, dst, paint);
  }

  @override
  bool shouldRepaint(covariant _ImageShapePainter oldDelegate) {
    // Repaint only if the image has changed.
    return image != oldDelegate.image;
  }
}

// CustomPainter that clips the canvas and draws an image
class _ImageShapePainter2 extends CustomPainter {
  final ui.Image? image;
  final double width;
  final double hight;

  _ImageShapePainter2({required this.image, required this.width, required this.hight});

  @override
  void paint(Canvas canvas, Size size) async {
    // Use static width and height for the shape
    // double staticWidth = width ?? 370;
    double staticWidth = width * 1.88;
    double staticHeight = hight;

    final paint = Paint()
      ..color = const Color(0xff763E97)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 0); // Top-left corner
    path.lineTo(staticWidth * 0.42, 0); // Top-right point of the shape
    path.lineTo(staticWidth * 0.38, staticHeight); // Bottom-right point
    path.lineTo(staticWidth * 0.38, staticHeight + 14); // Bottom-right point
    path.lineTo(6, staticHeight); // Bottom-left corner

    path.close();

    canvas.drawPath(path, paint);
  }

  void staticPaint(Canvas canvas, Size size) {
    // Use static width and height for the shape
    const double staticWidth = 200;
    const double staticHeight = 500;

    final paint = Paint()
      ..color = const Color(0xFFC81E8A)
      ..style = PaintingStyle.fill;

    final path = Path();
    path.moveTo(0, 30); // Top-left corner
    path.lineTo(staticWidth * 0.42, 30); // Top-right point of the shape
    path.lineTo(staticWidth * 0.52, staticHeight); // Bottom-right point
    path.lineTo(0, staticHeight); // Bottom-left corner
    path.close();

    canvas.drawPath(path, paint);
  }

  void imgPaint(Canvas canvas, Size size) {
    // Define the path, same as before
    final path = Path();
    path.moveTo(0, 50); // Top-left corner
    path.lineTo(size.width * 0.42, 50); // Top-right point of the shape
    path.lineTo(size.width * 0.52, size.height);
    path.lineTo(0, size.height);
    path.close();

    // Clip the canvas to the path. Any drawing after this will be confined to the path.
    canvas.clipPath(path);

    // Now, draw the image. We use drawImageRect to make it "cover" the area.
    final paint = Paint()..filterQuality = FilterQuality.high;

    // Define the source rectangle (the entire image)
    final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
    // Define the destination rectangle (the entire canvas area)
    final dst = Rect.fromLTWH(0, 0, size.width, size.height);

    // The canvas.drawImageRect call with BoxFit.cover logic
    canvas.drawImageRect(image!, src, dst, paint);
  }

  @override
  bool shouldRepaint(covariant _ImageShapePainter2 oldDelegate) {
    // Repaint only if the image has changed.
    return image != oldDelegate.image;
  }
}
