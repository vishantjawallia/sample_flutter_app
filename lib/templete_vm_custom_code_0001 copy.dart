// import 'dart:io';

// import 'dart:typed_data';

// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// // Begin custom widget code
// // DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// import 'dart:ui' as ui;

// import 'package:sample_flutter_app/main.dart';

// class TempleteVmCustomCode0001 extends StatelessWidget {
//   const TempleteVmCustomCode0001({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Center(
//         child: TempleteVM0001(
//           width: MediaQuery.of(context).size.width,
//           height: 450,
//           photo1: null,
//           photo2: null,
//           onPhoto1Tap: () async {},
//           onPhoto2Tap: () async {},
//         ),
//       ),
//     );
//   }
// }

// class TempleteVM0001 extends StatefulWidget {
//   const TempleteVM0001({
//     super.key,
//     @required this.width,
//     @required this.height,
//     @required this.photo1,
//     @required this.photo2,
//     @required this.onPhoto1Tap,
//     @required this.onPhoto2Tap,
//   });

//   final double? width;
//   final double? height;
//   final String? photo1;
//   final String? photo2;
//   final Future Function()? onPhoto1Tap;
//   final Future Function()? onPhoto2Tap;

//   @override
//   State<TempleteVM0001> createState() => _TempleteVM0001State();
// }

// class _TempleteVM0001State extends State<TempleteVM0001> {
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Container(
//         color: Colors.black,
//         child: Row(
//           children: [
//             Builder(builder: (context) {
//               double width2 = 160;
//               return SizedBox(
//                 width: width2,
//                 height: widget.height ?? 500,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     PainterImageScreen(height: widget.height, width: 160, img: widget.photo1),
//                     if (widget.photo1 == null) _buildPhotoPlaceholder(1, widget.onPhoto1Tap),
//                   ],
//                 ),
//               );
//             }),
//             const SizedBox(width: 8),
//             Builder(builder: (context) {
//               double width2 = 190;
//               return SizedBox(
//                 width: width2,
//                 height: widget.height ?? 500,
//                 child: Stack(
//                   alignment: Alignment.center,
//                   children: [
//                     PainterImageScreen2(height: widget.height, width: 190, img: widget.photo2),
//                     if (widget.photo2 == null)
//                       Transform.translate(
//                         offset: Offset(-(MediaQuery.of(context).size.width * 0.045), 0),
//                         child: _buildPhotoPlaceholder(2, widget.onPhoto2Tap),
//                       )
//                   ],
//                 ),
//               );
//             }),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class PainterImageScreen extends StatefulWidget {
//   final double? height;
//   final double? width;
//   final String? img;
//   const PainterImageScreen({
//     super.key,
//     required this.height,
//     required this.width,
//     this.img,
//   });

//   @override
//   _PainterImageScreenState createState() => _PainterImageScreenState();
// }

// class _PainterImageScreenState extends State<PainterImageScreen> {
//   ui.Image? _image;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.img == null) {
//       _loadImage();
//     }
//   }

//   Future<void> _loadImage() async {
//     try {
//       _isLoading = true;
//       // Load image bytes from network
//       // final Uint8List bytes = (await NetworkAssetBundle(Uri.parse(imageUrl)).load(imageUrl)).buffer.asUint8List();
//       final Uint8List bytes = await File(widget.img!).readAsBytes();

//       // Decode the bytes into a ui.Image
//       final ui.Codec codec = await ui.instantiateImageCodec(bytes);
//       final ui.FrameInfo frameInfo = await codec.getNextFrame();

//       setState(() {
//         _image = frameInfo.image;
//       });
//     } catch (e) {
//       if (kDebugMode) print("Error:=====>${e.toString()}");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       painter: _ImageShapePainter(image: null, hight: widget.height!, width: widget.width!),
//       size: Size.copy(
//         Size(widget.width!, widget.height!),
//       ),
//     );
//   }
// }

// class PainterImageScreen2 extends StatefulWidget {
//   final double? height;
//   final double? width;
//   final String? img;
//   const PainterImageScreen2({
//     super.key,
//     required this.height,
//     required this.width,
//     required this.img,
//   });

//   @override
//   _PainterImageScreen2State createState() => _PainterImageScreen2State();
// }

// class _PainterImageScreen2State extends State<PainterImageScreen2> {
//   ui.Image? _image;
//   bool _isLoading = true;

//   @override
//   void initState() {
//     super.initState();
//     if (widget.img != null) {
//       _loadImage();
//     }
//   }

//   Future<void> _loadImage() async {
//     try {
//       _isLoading = true;
//       // Load image bytes from network
//       // final Uint8List bytes = (await NetworkAssetBundle(Uri.parse(imageUrl)).load(imageUrl)).buffer.asUint8List();
//       final Uint8List bytes = await File(widget.img!).readAsBytes();

//       // Decode the bytes into a ui.Image
//       final ui.Codec codec = await ui.instantiateImageCodec(bytes);
//       final ui.FrameInfo frameInfo = await codec.getNextFrame();

//       setState(() {
//         _image = frameInfo.image;
//       });
//     } catch (e) {
//       if (kDebugMode) print("Error:=====>${e.toString()}");
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return CustomPaint(
//       painter: _ImageShapePainter2(image: null, hight: widget.height! - 40, width: widget.width!),
//       size: Size.copy(
//         Size(widget.width!, widget.height!),
//       ),
//     );
//   }
// }

// // CustomPainter that clips the canvas and draws an image
// class _ImageShapePainter extends CustomPainter {
//   final ui.Image? image;
//   final double width;
//   final double hight;

//   _ImageShapePainter({required this.image, required this.width, required this.hight});

//   @override
//   void paint(Canvas canvas, Size size) async {
//     if (image == null) {
//       staticPaint(canvas, size);
//     } else {
//       imgPaint(canvas, size);
//     }
//   }

//   void staticPaint(Canvas canvas, Size size) {
//     double staticWidth = width * 2.15;
//     double staticHeight = hight;

//     final paint = Paint()
//       ..color = const Color(0xFFC81E8A)
//       ..style = PaintingStyle.fill;

//     final path = Path();
//     path.moveTo(0, 20); // Top-left corner
//     path.lineTo(staticWidth * 0.42, 20); // Top-right point of the shape
//     path.lineTo(staticWidth * 0.52, staticHeight); // Bottom-right point
//     path.lineTo(0, staticHeight); // Bottom-left corner
//     path.close();

//     canvas.drawPath(path, paint);
//   }

//   void imgPaint(Canvas canvas, Size size) {
//     double staticWidth = width * 2.15;
//     double staticHeight = hight;

//     // Define the path, same as before
//     final path = Path();
//     path.moveTo(0, 20); // Top-left corner
//     path.lineTo(staticWidth * 0.42, 20); // Top-right point of the shape
//     path.lineTo(staticWidth * 0.52, staticHeight); // Bottom-right point
//     path.lineTo(0, staticHeight); // Bottom-left corner
//     // path.moveTo(0, 50); // Top-left corner
//     // path.lineTo(size.width * 0.35, 50); // Top-right point of the shape
//     // path.lineTo(size.width * 0.45, size.height);
//     // path.lineTo(0, size.height);
//     path.close();

//     // Clip the canvas to the path. Any drawing after this will be confined to the path.
//     canvas.clipPath(path);

//     // Now, draw the image. We use drawImageRect to make it "cover" the area.
//     final paint = Paint()..filterQuality = FilterQuality.high;

//     // Define the source rectangle (the entire image)
//     final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
//     // Define the destination rectangle (the entire canvas area)
//     final dst = Rect.fromLTWH(0, 0, size.width, size.height);

//     // The canvas.drawImageRect call with BoxFit.cover logic
//     canvas.drawImageRect(image!, src, dst, paint);
//   }

//   @override
//   bool shouldRepaint(covariant _ImageShapePainter oldDelegate) {
//     // Repaint only if the image has changed.
//     return image != oldDelegate.image;
//   }
// }

// // CustomPainter that clips the canvas and draws an image
// class _ImageShapePainter2 extends CustomPainter {
//   final ui.Image? image;
//   final double width;
//   final double hight;

//   _ImageShapePainter2({required this.image, required this.width, required this.hight});

//   @override
//   void paint(Canvas canvas, Size size) async {
//     if (image == null) {
//       staticPaint(canvas, size);
//     } else {
//       imgPaint(canvas, size);
//     }
//   }

//   void staticPaint(Canvas canvas, Size size) {
//     // Use static width and height for the shape
//     // double staticWidth = width ?? 370;
//     double staticWidth = width * 1.88;
//     double staticHeight = hight;

//     final paint = Paint()
//       ..color = const Color(0xff763E97)
//       ..style = PaintingStyle.fill;

//     final path = Path();
//     path.moveTo(0, 0); // Top-left corner

//     path.lineTo(staticWidth * 0.42, 0); // Top-right point of the shape
//     path.lineTo(staticWidth * 0.41, staticHeight); // Bottom-right point
//     path.lineTo(staticWidth * 0.41, staticHeight + 14); // Bottom-right point
//     path.lineTo(20, staticHeight); // Bottom-left corner

//     path.close();

//     canvas.drawPath(path, paint);
//   }

//   void imgPaint(Canvas canvas, Size size) {
//     double staticWidth = width * 1.88;
//     double staticHeight = hight;
//     // Define the path, same as before
//     final path = Path();

//     path.moveTo(0, 0); // Top-left corner
//     path.lineTo(staticWidth * 0.42, 0); // Top-right point of the shape
//     path.lineTo(staticWidth * 0.41, staticHeight); // Bottom-right point
//     path.lineTo(staticWidth * 0.41, staticHeight + 14); // Bottom-right point
//     path.lineTo(20, staticHeight); // Bottom-left corner
//     path.close();

//     // Clip the canvas to the path. Any drawing after this will be confined to the path.
//     canvas.clipPath(path);

//     // Now, draw the image. We use drawImageRect to make it "cover" the area.
//     final paint = Paint()..filterQuality = FilterQuality.high;

//     // Define the source rectangle (the entire image)
//     final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
//     // Define the destination rectangle (the entire canvas area)
//     final dst = Rect.fromLTWH(0, 0, size.width, size.height);

//     // The canvas.drawImageRect call with BoxFit.cover logic
//     canvas.drawImageRect(image!, src, dst, paint);
//   }

//   @override
//   bool shouldRepaint(covariant _ImageShapePainter2 oldDelegate) {
//     // Repaint only if the image has changed.
//     return image != oldDelegate.image;
//   }
// }

// // Widget for the circular photo placeholder
// Widget _buildPhotoPlaceholder(int number, Future Function()? onTap) {
//   return Material(
//     borderRadius: BorderRadius.circular(200),
//     elevation: 10,
//     color: TempleteOne.photoCircleBg,
//     child: InkWell(
//       borderRadius: BorderRadius.circular(200),
//       onTap: onTap,
//       child: Container(
//         width: 98,
//         height: 98,
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//           color: Colors.white.withOpacity(0.3),
//           // color: photoCircleBg,
//           shape: BoxShape.circle,
//         ),
//         child: Container(
//           width: 80,
//           height: 80,
//           padding: const EdgeInsets.all(8),
//           decoration: const BoxDecoration(
//             color: TempleteOne.photoCircleBg,
//             // color: photoCircleBg,
//             shape: BoxShape.circle,
//           ),
//           child: Center(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 10),
//                 const Text(
//                   'PHOTO',
//                   style: TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontFamily: 'BebasNeue',
//                   ),
//                   textAlign: TextAlign.center,
//                 ),
//                 Text(
//                   '$number',
//                   textAlign: TextAlign.center,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 22,
//                     fontWeight: FontWeight.w800,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     ),
//   );
// }
