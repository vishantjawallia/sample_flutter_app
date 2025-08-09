// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';

// // import 'package:sample_flutter_app/triangle_icon.dart';
// class Header extends StatelessWidget {
//   final String leftText;
//   final String ultraText;
//   final String stereoText;
//   final String phonicText;
//   final String recordingText;
//   final double? height;

//   const Header({
//     Key? key,
//     this.leftText = 'BSS 1316',
//     this.ultraText = 'ULTRA',
//     this.stereoText = 'STEREO',
//     this.phonicText = 'PHONIC',
//     this.recordingText = 'RECORDING',
//     this.height,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Positioned(
//       top: 0,
//       left: 0,
//       right: 0,
//       height: height ?? MediaQuery.of(context).size.height * 0.038,
//       child: Container(
//         color: const Color(0xFF382758),
//         padding: const EdgeInsets.only(left: 15),
//         child: Row(
//           children: [
//             Text(
//               leftText,
//               style: const TextStyle(color: Color(0xFFEADDC5), fontSize: 8),
//             ),
//             const Spacer(),
//             // The "ULTRA STEREO PHONIC RECORDING" section
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Row(
//                   children: [
//                     Text(
//                       ultraText,
//                       style: GoogleFonts.robotoSlab(
//                           color: const Color(0xffcdc646), // Yellow text
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(width: 4),
//                     Text(
//                       stereoText,
//                       style: GoogleFonts.robotoSlab(
//                           color: Colors.white, // White text
//                           fontSize: 10,
//                           fontWeight: FontWeight.bold),
//                     ),
//                     const SizedBox(width: 8),
//                   ],
//                 ),
//                 // The diamond/triangle shape in the middle
//                 Transform.translate(
//                   offset: const Offset(8.5, 0),
//                   child: const Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       TriangleIcon(color: Colors.white),
//                       TriangleIcon(color: Color(0xffe9cb30), direction: 2),
//                     ],
//                   ),
//                 ),
//                 // The "PHONIC RECORDING" part with an orange background
//                 Row(
//                   children: [
//                     const TriangleIcon(
//                       direction: 5,
//                       color: Color(0xffF15934),
//                     ),
//                     Container(
//                       color: const Color(0xffF15934),
//                       height: double.infinity,
//                       padding: const EdgeInsets.only(left: 8),
//                       child: Row(
//                         children: [
//                           Text(
//                             phonicText,
//                             style: GoogleFonts.robotoSlab(
//                               color: Colors.white,
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(width: 4),
//                           Text(
//                             recordingText,
//                             style: GoogleFonts.robotoSlab(
//                               color: const Color(0xffcdc646),
//                               fontSize: 10,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                           const SizedBox(width: 8),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// /// A custom widget that draws a triangle (arrow) icon using CustomPaint.
// /// [direction] can be used to rotate the arrow (0 = down, 1 = right, 2 = up, 3 = left).
// class TriangleIcon extends StatelessWidget {
//   final double size;
//   final Color color;
//   final int direction; // 0: down, 1: right, 2: up, 3: left

//   const TriangleIcon({
//     Key? key,
//     this.size = 16.3,
//     this.color = Colors.black,
//     this.direction = 0,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Transform.rotate(
//       angle: direction * (3.1415926535 / 2),
//       child: CustomPaint(
//         size: Size.square(size),
//         painter: _TrianglePainter(color: color),
//       ),
//     );
//   }
// }

// class _TrianglePainter extends CustomPainter {
//   final Color color;

//   _TrianglePainter({required this.color});

//   @override
//   void paint(Canvas canvas, Size size) {
//     final paint = Paint()
//       ..color = color
//       ..style = PaintingStyle.fill;

//     final path = Path();
//     // Make the base of the triangle wider (closer to the full width)
//     // We'll inset the top points slightly to make the base more prominent
//     const double baseInset = 1.5; // 10% inset from each side for the top points
//     final double leftX = size.width * baseInset;
//     final double rightX = size.width * (1 - baseInset);

//     path.moveTo(size.width / 2, size.height); // Bottom center (base)
//     path.lineTo(leftX, 0); // Top left (inset)
//     path.lineTo(rightX, 0); // Top right (inset)
//     path.close();

//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(_TrianglePainter oldDelegate) {
//     return oldDelegate.color != color;
//   }
// }
