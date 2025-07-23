import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:sample_flutter_app/templete_vm_custom_code_0001.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Album Cover Template',
      theme: ThemeData(
        brightness: Brightness.light,
      ),
      home: const TempleteVmCustomCode0001(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TempleteOne extends StatefulWidget {
  final String leftText;
  final String ultraText;
  final String stereoText;
  final String phonicText;
  final String recordingText;
  final File? photo1;
  final File? photo12;
  final VoidCallback? onTapPhoto1;
  final VoidCallback? onTapPhoto2;
  const TempleteOne({
    super.key,
    this.leftText = 'BSS 1316',
    this.ultraText = 'ULTRA',
    this.stereoText = 'STEREO',
    this.phonicText = 'PHONIC',
    this.recordingText = 'RECORDING',
    this.photo1,
    this.photo12,
    this.onTapPhoto1,
    this.onTapPhoto2,
  });

  // Define colors from the image
  static const Color magentaShapeColor = Color(0xFFC81E8A);
  static const Color photoCircleBg = Color(0x99562F76);
  @override
  State<TempleteOne> createState() => _TempleteOneState();
}

class _TempleteOneState extends State<TempleteOne> {
  ui.Image? p1;
  ui.Image? p2;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  // Semi-transparent purple
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEADDC5), // Beige background from original
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.038,
              child: Container(
                color: const Color(0xFF382758),
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    Text(
                      widget.leftText,
                      style: const TextStyle(color: Color(0xFFEADDC5), fontSize: 8),
                    ),
                    const Spacer(),
                    // The "ULTRA STEREO PHONIC RECORDING" section
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Text(
                              widget.ultraText,
                              style: GoogleFonts.robotoSlab(
                                  color: const Color(0xffcdc646), // Yellow text
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 4),
                            Text(
                              widget.stereoText,
                              style: GoogleFonts.robotoSlab(
                                  color: Colors.white, // White text
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ),
                        // The diamond/triangle shape in the middle
                        Transform.translate(
                          offset: const Offset(8.5, 0),
                          child: const Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              TriangleIcon(color: Colors.white),
                              TriangleIcon(color: Color(0xffe9cb30), direction: 2),
                            ],
                          ),
                        ),
                        // The "PHONIC RECORDING" part with an orange background
                        Row(
                          children: [
                            const TriangleIcon(
                              direction: 5,
                              color: Color(0xffF15934),
                            ),
                            Container(
                              color: const Color(0xffF15934),
                              height: double.infinity,
                              padding: const EdgeInsets.only(left: 8),
                              child: Row(
                                children: [
                                  Text(
                                    widget.phonicText,
                                    style: GoogleFonts.robotoSlab(
                                      color: Colors.white,
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    widget.recordingText,
                                    style: GoogleFonts.robotoSlab(
                                      color: const Color(0xffcdc646),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
              height: 500,
              decoration: const BoxDecoration(color: Colors.black
                  // Adding a thin border to mimic the full design's edge
                  // border: Border.all(color: Colors.black, width: 2),
                  ),
              child: Stack(
                children: [
                  Row(
                    children: [
                      // 1. Black background to show through the gap in a full layout
                      // Container(
                      //   color: Colors.black,
                      //   width: MediaQuery.of(context).size.width,
                      // ),

                      // // 2. Use CustomPaint to draw the angled magenta shape
                      // CustomPaint(
                      //   // Use Size.infinite to make the painter fill the parent Stack
                      //   size: Size.infinite,
                      //   painter: PainterImageScreen(),
                      //   // painter: _MagentaShapePainter(color: magentaShapeColor),
                      // ),
                      // const PainterImageScreen(),
                      // Text('lnkln'),
                      // Text('lnkln'),
                      // Text('lnkln'),
                      // Text('lnkln'),
                      Builder(builder: (context) {
                        var width2 = MediaQuery.of(context).size.width * 0.4;
                        var width3 = MediaQuery.of(context).size.width * 0.16;
                        return Container(
                          width: width2,
                          height: 500,
                          // color: Colors.red,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                painter: _ImageShapePainter(image: p1, hight: 500, width: width2 + width3),
                                size: Size.copy(Size(width2, 500)),
                              ),
                              _buildPhotoPlaceholder(1),
                            ],
                          ),
                        );
                      }),
                      SizedBox(width: MediaQuery.of(context).size.width * 0.035),
                      Builder(builder: (context) {
                        var width2 = MediaQuery.of(context).size.width * 0.5;
                        var width3 = MediaQuery.of(context).size.width * 0.45;
                        return SizedBox(
                          width: width2,
                          height: 500,
                          // color: Colors.white,
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomPaint(
                                painter: _ImageShapePainter2(image: p2, width: width2 + width3, hight: 460),
                                size: Size.copy(Size(width2, 500)),
                              ),
                              Transform.translate(
                                offset: Offset(-(MediaQuery.of(context).size.width * 0.045), 0),
                                child: _buildPhotoPlaceholder(2),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  const Positioned(
                    top: 34,
                    right: 0,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'PARTY IN THE\nPURPLE RAIN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          height: 1.1,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ),
                  const Positioned(
                    bottom: 84,
                    right: 0,
                    child: Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Willie "Dude" MacDude\nJumpin\' Joe Jumpster',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 24,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'Sparktone',
                            style: GoogleFonts.pacifico(
                              color: Colors.white,
                              fontSize: 28,
                            ),
                          ),
                          const Text(
                            'RECORDS',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              letterSpacing: 2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget for the circular photo placeholder
  Widget _buildPhotoPlaceholder(int number) {
    return Material(
      borderRadius: BorderRadius.circular(200),
      elevation: 10,
      color: TempleteOne.photoCircleBg,
      child: InkWell(
        borderRadius: BorderRadius.circular(200),
        onTap: () {
          // INSERT_YOUR_CODE

          // Use image_picker and image_cropper to pick and crop an image
          // Note: This is a StatelessWidget, so you can't setState or update the image here.
          // You should refactor to StatefulWidget to actually update the UI with the picked image.
          // For now, just call the appropriate callback if provided.

          if (number == 1 && widget.onTapPhoto1 != null) {
            widget.onTapPhoto1!();
          } else if (number == 2 && widget.onTapPhoto2 != null) {
            widget.onTapPhoto2!();
          }
        },
        child: Container(
          width: 118,
          height: 118,
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            // color: photoCircleBg,
            shape: BoxShape.circle,
          ),
          child: Container(
            width: 100,
            height: 100,
            padding: const EdgeInsets.all(10),
            decoration: const BoxDecoration(
              color: TempleteOne.photoCircleBg,
              // color: photoCircleBg,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    'PHOTO',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontFamily: 'BebasNeue', // Use a similar font if available
                    ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    '$number',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// CustomPainter that clips the canvas and draws an image
class _ImageShapePainter extends CustomPainter {
  final ui.Image? image;
  final double? width;
  final double? hight;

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
    // Use static width and height for the shape
    double staticWidth = (width! * 1.48) ?? 360;
    double staticHeight = hight ?? 500;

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
  final double? width;
  final double? hight;

  _ImageShapePainter2({required this.image, required this.width, required this.hight});

  @override
  void paint(Canvas canvas, Size size) async {
    // Use static width and height for the shape
    double staticWidth = width ?? 370;
    double staticHeight = hight ?? 460;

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

//==============================================================================
// The Main Purple Panel Widget
// This widget creates the custom shape and lays out all the text content.
//==============================================================================
class PurpleTiltedPanel extends StatelessWidget {
  const PurpleTiltedPanel({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // The ClipPath widget uses a custom clipper to create the unique tilted shape.
    return ClipPath(
      clipper: TiltedPanelClipper(tilt: 0.15),
      child: Container(
        color: const Color(0xFF6A2C91), // The main purple color
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Album Title
            Text(
              'PARTY IN THE\nPURPLE RAIN',
              style: GoogleFonts.oswald(
                color: Colors.white,
                fontSize: 32,
                fontWeight: FontWeight.w400,
                height: 1.2,
              ),
            ),
            const Spacer(flex: 2),

            // Photo Placeholder
            const PhotoPlaceholder(
              number: '2',
              color: Color(0xFF4C1F6A), // Darker purple for the circle
            ),
            const Spacer(flex: 3),

            // Artist Name
            Text(
              'Willie “Dude” MacDude\nJumpin’ Joe Jumpster',
              style: GoogleFonts.lato(
                color: Colors.white,
                fontSize: 16,
                height: 1.4,
              ),
            ),
            const Spacer(flex: 2),

            // Record Label Logo
            const SparktoneLogo(label: 'Sparktone'),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

//==============================================================================
// Custom Clipper for the Tilted Shape
// This class defines the geometry of the panel.
//==============================================================================
class TiltedPanelClipper extends CustomClipper<Path> {
  final double tilt;

  TiltedPanelClipper({this.tilt = 0.1});

  @override
  Path getClip(Size size) {
    final path = Path();
    // Path creates a trapezoid shape that leans to the right.
    path.moveTo(size.width * tilt, 0); // Top-left corner, indented
    path.lineTo(size.width, 0); // Top-right corner
    path.lineTo(size.width - (size.width * tilt), size.height); // Bottom-right
    path.lineTo(0, size.height); // Bottom-left corner
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

//==============================================================================
// Helper Widgets for Content
//==============================================================================

/// The circular placeholder for "PHOTO 2".
class PhotoPlaceholder extends StatelessWidget {
  final String number;
  final Color? color;

  const PhotoPlaceholder({Key? key, required this.number, this.color}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 80,
      height: 80,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: Center(
        child: Text(
          'PHOTO\n$number',
          textAlign: TextAlign.center,
          style: GoogleFonts.lato(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

/// A widget to represent the "Sparktone RECORDS" logo.
class SparktoneLogo extends StatelessWidget {
  final String label;
  const SparktoneLogo({Key? key, required this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: GoogleFonts.kalam(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          'RECORDS',
          style: GoogleFonts.lato(
            color: Colors.white,
            fontSize: 10,
            letterSpacing: 1.5,
          ),
        ),
        Container(
          width: 80,
          height: 2,
          color: Colors.white,
        ),
      ],
    );
  }
}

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
