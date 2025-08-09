// import 'package:flutter/material.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'header.dart';
// import 'dart:math' as math;

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: 'Sample Flutter App',
//       theme: ThemeData(
//         primarySwatch: Colors.deepPurple,
//         useMaterial3: true,
//       ),
//       home: const AlbumCoverScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// //==============================================================================
// // Main Screen Widget
// //==============================================================================
// class AlbumCoverScreen extends StatelessWidget {
//   const AlbumCoverScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // The light tan background color of the page
//       backgroundColor: const Color(0xFFEADDC5),
//       body: Center(
//         child: Container(
//           width: 400,
//           height: 400,
//           // The blue border around the album cover
//           decoration: BoxDecoration(
//             border: Border.all(color: const Color(0xFF00AEEF), width: 2),
//           ),
//           child: const AlbumCover(
//             albumTitle: 'PARTY IN THE\nPURPLE RAIN',
//             artistName: 'Willie “Dude” MacDude\nJumpin’ Joe Jumpster',
//             recordLabel: 'Sparktone',
//             catalogNumber: 'BSS 1316',
//           ),
//         ),
//       ),
//     );
//   }
// }

// //==============================================================================
// // The Main Album Cover Widget with Dynamic Data
// //==============================================================================
// class AlbumCover extends StatelessWidget {
//   final String albumTitle;
//   final String artistName;
//   final String recordLabel;
//   final String catalogNumber;

//   const AlbumCover({
//     Key? key,
//     required this.albumTitle,
//     required this.artistName,
//     required this.recordLabel,
//     required this.catalogNumber,
//   }) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         // Using the reusable header from the previous example
//         TempleteHeaderOne(leftText: catalogNumber),
//         // The main content area with the two tilted panels
//         Expanded(
//           child: Stack(
//             children: [
//               // 1. Black background fills the available space
//               Container(color: Colors.black),

//               // 2. The left magenta panel ("Photo 1")
//               Positioned(
//                 top: 0,
//                 left: -20,
//                 bottom: 0,
//                 width: 220,
//                 child: ClipPath(
//                   clipper: TiltedPanelClipper(tilt: 0.1),
//                   child: Container(
//                     color: const Color(0xFFC71585),
//                     child: const Center(
//                       child: PhotoPlaceholder(number: '1'),
//                     ),
//                   ),
//                 ),
//               ),

//               // 3. The right purple panel with all the text
//               Positioned(
//                 top: 0,
//                 right: -30,
//                 bottom: 0,
//                 width: 250,
//                 child: ClipPath(
//                   clipper: TiltedPanelClipper(tilt: -0.15),
//                   child: Container(
//                     color: const Color(0xFF6A2C91),
//                     padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           albumTitle,
//                           style: GoogleFonts.oswald(
//                             color: Colors.white,
//                             fontSize: 32,
//                             fontWeight: FontWeight.w400,
//                             height: 1.2,
//                           ),
//                         ),
//                         const Spacer(flex: 2),
//                         const PhotoPlaceholder(number: '2', color: Color(0xFF4C1F6A)),
//                         const Spacer(flex: 3),
//                         Text(
//                           artistName,
//                           style: GoogleFonts.lato(
//                             color: Colors.white,
//                             fontSize: 16,
//                             height: 1.4,
//                           ),
//                         ),
//                         const Spacer(flex: 2),
//                         SparktoneLogo(label: recordLabel),
//                         const SizedBox(height: 10),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }

// //==============================================================================
// // Helper Widgets and Painters
// //==============================================================================

// /// A custom clipper to create the tilted, trapezoid-like shapes.
// class TiltedPanelClipper extends CustomClipper<Path> {
//   final double tilt; // Positive for right lean, negative for left lean

//   TiltedPanelClipper({this.tilt = 0.1});

//   @override
//   Path getClip(Size size) {
//     final path = Path();
//     path.moveTo(size.width * tilt, 0); // Top-left
//     path.lineTo(size.width, 0); // Top-right
//     path.lineTo(size.width - (size.width * tilt), size.height); // Bottom-right
//     path.lineTo(0, size.height); // Bottom-left
//     path.close();
//     return path;
//   }

//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// }

// /// The placeholder for "PHOTO 1" and "PHOTO 2".
// class PhotoPlaceholder extends StatelessWidget {
//   final String number;
//   final Color? color;

//   const PhotoPlaceholder({Key? key, required this.number, this.color}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: 80,
//       height: 80,
//       decoration: BoxDecoration(
//         color: color ?? const Color(0xFFB51278),
//         shape: BoxShape.circle,
//       ),
//       child: Center(
//         child: Text(
//           'PHOTO\n$number',
//           textAlign: TextAlign.center,
//           style: GoogleFonts.lato(
//             color: Colors.white,
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//     );
//   }
// }

// /// A widget to represent the "Sparktone RECORDS" logo.
// class SparktoneLogo extends StatelessWidget {
//   final String label;
//   const SparktoneLogo({Key? key, required this.label}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           label,
//           style: GoogleFonts.kalam(
//             color: Colors.white,
//             fontSize: 26,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//         Text(
//           'RECORDS',
//           style: GoogleFonts.lato(
//             color: Colors.white,
//             fontSize: 10,
//             letterSpacing: 1.5,
//           ),
//         ),
//         Container(
//           width: 80,
//           height: 2,
//           color: Colors.white,
//         ),
//       ],
//     );
//   }
// }

// // The Header from your previous request, required for the layout.
// class TempleteHeaderOne extends StatelessWidget {
//   final String leftText;
//   const TempleteHeaderOne({Key? key, required this.leftText}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: 35,
//       color: const Color(0xFF382758),
//       padding: const EdgeInsets.symmetric(horizontal: 15),
//       child: Row(children: [
//         Text(leftText, style: const TextStyle(color: Color(0xFFEADDC5), fontSize: 8)),
//         const Spacer(),
//         Row(children: [
//           Text('ULTRA', style: GoogleFonts.robotoSlab(color: const Color(0xffcdc646), fontSize: 10, fontWeight: FontWeight.bold)),
//           const SizedBox(width: 4),
//           Text('STEREO', style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
//           const SizedBox(width: 8),
//           Transform.translate(
//               offset: const Offset(4.0, 0),
//               child: const Column(
//                   mainAxisAlignment: MainAxisAlignment.center, children: [TriangleIcon(size: 8, color: Colors.white, direction: 2), TriangleIcon(size: 8, color: Color(0xffe9cb30), direction: 0)])),
//           Row(children: [
//             const TriangleIcon(size: 18, color: Color(0xffF15934), direction: 1),
//             Container(
//                 color: const Color(0xffF15934),
//                 height: double.infinity,
//                 padding: const EdgeInsets.symmetric(horizontal: 8),
//                 alignment: Alignment.center,
//                 child: Row(children: [
//                   Text('PHONIC', style: GoogleFonts.robotoSlab(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
//                   const SizedBox(width: 4),
//                   Text('RECORDING', style: GoogleFonts.robotoSlab(color: const Color(0xffcdc646), fontSize: 10, fontWeight: FontWeight.bold)),
//                 ]))
//           ])
//         ])
//       ]),
//     );
//   }
// }

// class TriangleIcon extends StatelessWidget {
//   final double size;
//   final Color color;
//   final int direction;
//   const TriangleIcon({Key? key, this.size = 10.0, required this.color, this.direction = 0}) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return Transform.rotate(angle: direction * (math.pi / 2), child: CustomPaint(size: Size.square(size), painter: _TrianglePainter(color: color)));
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
//     final path = Path()
//       ..moveTo(0, 0)
//       ..lineTo(size.width, 0)
//       ..lineTo(size.width / 2, size.height)
//       ..close();
//     canvas.drawPath(path, paint);
//   }

//   @override
//   bool shouldRepaint(_TrianglePainter oldDelegate) => oldDelegate.color != color;
// }




// // ---------------------------
// // ---------------------------
// // ---------------------------
// // ---------------------------
// // ---------------------------
// // ---------------------------
// // ---------------------------
// // ---------------------------

// // // import 'package:flutter/material.dart';
// // // import 'package:google_fonts/google_fonts.dart';
// // import 'dart:typed_data';
// // import 'dart:ui' as ui;

// // import 'package:flutter/material.dart';
// // import 'package:flutter/services.dart';
// // import 'package:google_fonts/google_fonts.dart';
// // import 'package:sample_flutter_app/header.dart';
// // import 'package:sample_flutter_app/triangle_icon.dart';

// // // // Main application setup
// // // void main() {
// // //   runApp(const MyApp());
// // // }

// // // class MyApp extends StatelessWidget {
// // //   const MyApp({super.key});

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return MaterialApp(
// // //       title: 'Album Cover Template',
// // //       theme: ThemeData(
// // //         brightness: Brightness.light,
// // //         // Using GoogleFonts for the main text theme
// // //         textTheme: GoogleFonts.bebasNeueTextTheme(),
// // //       ),
// // //       home: const AlbumCoverTemplate(),
// // //       debugShowCheckedModeBanner: false,
// // //     );
// // //   }
// // // }

// // // // The main widget for the album cover
// // // class AlbumCoverTemplate extends StatelessWidget {
// // //   const AlbumCoverTemplate({super.key});

// // //   // Define colors from the image for easy reuse and modification
// // //   static const Color beigeBackground = Color(0xFFEADDC5);
// // //   static const Color magentaShape = Color(0xFFC81E8A);
// // //   static const Color purpleShape = Color(0xFF6F3A96);
// // //   static const Color bannerBg = Color(0xFF382758);
// // //   static const Color bannerOrange = Color(0xFFF47B20);
// // //   static const Color photoCircleBg = Color(0x99562F76); // Semi-transparent purple

// // //   @override
// // //   Widget build(BuildContext context) {
// // //     return Scaffold(
// // //       backgroundColor: beigeBackground,
// // //       body: Center(
// // //         // AspectRatio ensures the cover is always square
// // //         child: AspectRatio(
// // //           aspectRatio: 1,
// // //           // Use a LayoutBuilder to get the constraints for responsive sizing
// // //           child: LayoutBuilder(
// // //             builder: (context, constraints) {
// // //               final double width = constraints.maxWidth;
// // //               final double height = constraints.maxHeight;

// // //               return Stack(
// // //                 children: [
// // //                   // 1. Black background fills the entire container
// // //                   Container(color: Colors.black),

// // //                   // 2. Left magenta shape
// // //                   // _buildLeftShape(),

// // //                   // 3. Right purple shape
// // //                   // _buildRightShape(),

// // //                   // 4. Top banner, passing constraints for responsive height
// // //                   _buildTopBanner(height),
// // //                 ],
// // //               );
// // //             },
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // Widget for the left magenta shape and its content
// // //   Widget _buildLeftShape() {
// // //     return ClipPath(
// // //       clipper: _LeftShapeClipper(),
// // //       child: Container(
// // //         color: magentaShape,
// // //         child: Align(
// // //           alignment: const Alignment(-0.2, -0.3),
// // //           child: _buildPhotoPlaceholder(1),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // Widget for the right purple shape and its content
// // //   Widget _buildRightShape() {
// // //     return ClipPath(
// // //       clipper: _RightShapeClipper(),
// // //       child: Container(
// // //         color: purpleShape,
// // //         child: Padding(
// // //           padding: const EdgeInsets.fromLTRB(40, 60, 20, 20),
// // //           child: Column(
// // //             crossAxisAlignment: CrossAxisAlignment.start,
// // //             children: [
// // //               const Text(
// // //                 'PARTY IN THE\nPURPLE RAIN',
// // //                 style: TextStyle(
// // //                   color: Colors.white,
// // //                   fontSize: 48,
// // //                   height: 1.1,
// // //                   letterSpacing: 1.5,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 50),
// // //               _buildPhotoPlaceholder(2),
// // //               const Spacer(),
// // //               const Text(
// // //                 'Willie "Dude" MacDude\nJumpin\' Joe Jumpster',
// // //                 style: TextStyle(
// // //                   color: Colors.white,
// // //                   fontSize: 22,
// // //                   height: 1.3,
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 20),
// // //               // Logo approximation using a script font
// // //               Align(
// // //                 alignment: Alignment.bottomRight,
// // //                 child: Column(
// // //                   crossAxisAlignment: CrossAxisAlignment.end,
// // //                   children: [
// // //                     Text(
// // //                       'Sparktone',
// // //                       style: GoogleFonts.pacifico(
// // //                         color: Colors.white,
// // //                         fontSize: 28,
// // //                       ),
// // //                     ),
// // //                     const Text(
// // //                       'RECORDS',
// // //                       style: TextStyle(
// // //                         color: Colors.white,
// // //                         fontSize: 10,
// // //                         letterSpacing: 2,
// // //                       ),
// // //                     ),
// // //                   ],
// // //                 ),
// // //               ),
// // //               const SizedBox(height: 10),
// // //             ],
// // //           ),
// // //         ),
// // //       ),
// // //     );
// // //   }

// // //   // Widget for the circular photo placeholders
// // //   Widget _buildPhotoPlaceholder(int number) {
// // //     return Container(
// // //       width: 100,
// // //       height: 100,
// // //       decoration: const BoxDecoration(
// // //         color: photoCircleBg,
// // //         shape: BoxShape.circle,
// // //       ),
// // //       child: Center(
// // //         child: Column(
// // //           mainAxisAlignment: MainAxisAlignment.center,
// // //           children: [
// // //             const Text(
// // //               'PHOTO',
// // //               style: TextStyle(
// // //                 color: Colors.white,
// // //                 fontSize: 16,
// // //                 letterSpacing: 1,
// // //               ),
// // //             ),
// // //             Text(
// // //               '$number',
// // //               style: const TextStyle(
// // //                 color: Colors.white,
// // //                 fontSize: 36,
// // //                 fontWeight: FontWeight.bold,
// // //               ),
// // //             ),
// // //           ],
// // //         ),
// // //       ),
// // //     );
// // //   }

// // // }

// // // // CustomClipper for the left magenta shape
// // // class _LeftShapeClipper extends CustomClipper<Path> {
// // //   @override
// // //   Path getClip(Size size) {
// // //     final path = Path();
// // //     // These points define the trapezoid shape on the left.
// // //     // The shape starts below the banner.
// // //     final double bannerHeight = size.height * 0.12;
// // //     path.moveTo(0, bannerHeight);
// // //     path.lineTo(size.width * 0.52, bannerHeight);
// // //     path.lineTo(size.width * 0.42, size.height);
// // //     path.lineTo(0, size.height);
// // //     path.close();
// // //     return path;
// // //   }

// // //   @override
// // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // }

// // // // CustomClipper for the right purple shape
// // // class _RightShapeClipper extends CustomClipper<Path> {
// // //   @override
// // //   Path getClip(Size size) {
// // //     final path = Path();
// // //     // These points define the trapezoid shape on the right,
// // //     // leaving a small black gap between it and the left shape.
// // //     final double bannerHeight = size.height * 0.12;
// // //     path.moveTo(size.width * 0.55, bannerHeight);
// // //     path.lineTo(size.width, bannerHeight);
// // //     path.lineTo(size.width, size.height);
// // //     path.lineTo(size.width * 0.45, size.height);
// // //     path.close();
// // //     return path;
// // //   }

// // //   @override
// // //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // // }

// // // CustomPainter for the diamond shape in the banner
// // class _BannerDiamondPainter extends CustomPainter {
// //   @override
// //   void paint(Canvas canvas, Size size) {
// //     final paintYellow = Paint()..color = const Color(0xFFEFE670);
// //     final paintWhite = Paint()..color = Colors.white;

// //     // Path for the left (yellow) half of the diamond
// //     final pathLeft = Path();
// //     pathLeft.moveTo(size.width * 0.5, 0); // Top point
// //     pathLeft.lineTo(0, size.height * 0.5); // Left point
// //     pathLeft.lineTo(size.width * 0.5, size.height); // Bottom point
// //     pathLeft.close();
// //     canvas.drawPath(pathLeft, paintYellow);

// //     // // Path for the right (white) half of the diamond
// //     // final pathRight = Path();
// //     // pathRight.moveTo(size.width * 0.5, 0); // Top point
// //     // pathRight.lineTo(size.width, size.height * 0.5); // Right point
// //     // pathRight.lineTo(size.width * 0.5, size.height); // Bottom point
// //     // pathRight.close();
// //     // canvas.drawPath(pathRight, paintWhite);
// //   }

// //   @override
// //   bool shouldRepaint(CustomPainter oldDelegate) => false;
// // }

// // void main() {
// //   runApp(const MyApp());
// // }

// // class MyApp extends StatelessWidget {
// //   const MyApp({super.key});

// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       title: 'Album Cover Template',
// //       theme: ThemeData(
// //         brightness: Brightness.light,
// //         // Using GoogleFonts for the main text theme
// //         // textTheme: GoogleFonts.robotoS(),
// //       ),
// //       home: const PinkShapeScreen(),
// //       debugShowCheckedModeBanner: false,
// //     );
// //   }
// // }

// // class PinkShapeScreen extends StatelessWidget {
// //   const PinkShapeScreen({super.key});

// //   // Define colors from the image
// //   static const Color magentaShapeColor = Color(0xFFC81E8A);
// //   static const Color photoCircleBg = Color(0x99562F76); // Semi-transparent purple

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: const Color(0xFFEADDC5), // Beige background from original
// //       body: Column(
// //         crossAxisAlignment: CrossAxisAlignment.center,
// //         mainAxisAlignment: MainAxisAlignment.center,
// //         children: [
// //           Container(
// //             height: 33,
// //             child: const Header(),
// //           ),
// //           Container(
// //             // width: MediaQuery.of(context).size.width,
// //             height: 500,
// //             decoration: const BoxDecoration(color: Colors.black
// //                 // Adding a thin border to mimic the full design's edge
// //                 // border: Border.all(color: Colors.black, width: 2),
// //                 ),
// //             child: Row(
// //               children: [
// //                 // 1. Black background to show through the gap in a full layout
// //                 // Container(
// //                 //   color: Colors.black,
// //                 //   width: MediaQuery.of(context).size.width,
// //                 // ),

// //                 // // 2. Use CustomPaint to draw the angled magenta shape
// //                 // CustomPaint(
// //                 //   // Use Size.infinite to make the painter fill the parent Stack
// //                 //   size: Size.infinite,
// //                 //   painter: PainterImageScreen(),
// //                 //   // painter: _MagentaShapePainter(color: magentaShapeColor),
// //                 // ),
// //                 // const PainterImageScreen(),
// //                 // Text('lnkln'),
// //                 // Text('lnkln'),
// //                 // Text('lnkln'),
// //                 // Text('lnkln'),
// //                 Container(
// //                   // height: 600,
// //                   color: Colors.black,
// //                   child: CustomPaint(
// //                     painter: _ImageShapePainter(image: null),
// //                     size: Size.infinite,
// //                     //  Column(
// //                     //   children: <Widget>[
// //                     //     if (!_isLoading) Center(child: const CircularProgressIndicator()),
// //                     //   ],
// //                     // ),
// //                   ),
// //                 ),
// //                 // Transform.translate(
// //                 //   offset: const Offset(180, 0),
// //                 //   child: const PainterImageScreen(),
// //                 // ),
// //                 // ClipPath(
// //                 //   clipper: TiltedPanelClipper(tilt: 0.15),
// //                 //   child: Container(
// //                 //     color: const Color(0xFF6A2C91), // The main purple color
// //                 //     // padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
// //                 //     child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: []),
// //                 //   ),
// //                 // ),
// //                 // 3. Position the "PHOTO 1" placeholder
// //                 // Alignment is used for relative positioning.
// //                 // (-0.5, -0.5) places it in the top-left quadrant of the container.
// //                 // Align(
// //                 //   // alignment: const Alignment(-0.5, -0.5),
// //                 //   child: _buildPhotoPlaceholder(1),
// //                 // ),
// //                 // 4. Top banner, passing constraints for responsive height
// //                 // The previous image URL is not a direct image link and causes an "Invalid image data" error.
// //                 // Replace with a valid direct image URL or use a placeholder asset.
// //                 // Example using a placeholder from placeholder.com:
// //                 // Image.network(
// //                 //   'https://drive.google.com/u/0/drive-viewer/AKGpihb7Eqis7F-Jth7OOn64HdwCb2Nk0Ta0Qg4tjPfymsBgR9NFFrLgTEUBsipc6TGZ80XFap2JR2gnd93dXGeXXoGbtYo-U9tIQQ=s1600-rw-v1',
// //                 //   // height: 50,
// //                 //   width: double.infinity,
// //                 //   fit: BoxFit.cover,
// //                 // ),
// //                 // Header(),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }

// //   // Widget for the circular photo placeholder
// //   Widget _buildPhotoPlaceholder(int number) {
// //     return Container(
// //       width: 120,
// //       height: 120,
// //       decoration: const BoxDecoration(
// //         color: photoCircleBg,
// //         shape: BoxShape.circle,
// //       ),
// //       child: Center(
// //         child: Column(
// //           mainAxisAlignment: MainAxisAlignment.center,
// //           crossAxisAlignment: CrossAxisAlignment.center,
// //           children: [
// //             const SizedBox(height: 10),
// //             const Text(
// //               'PHOTO',
// //               style: TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 20,
// //                 // letterSpacing: 2,
// //                 fontFamily: 'BebasNeue', // Use a similar font if available
// //               ),
// //               textAlign: TextAlign.center,
// //             ),
// //             Text(
// //               '$number',
// //               textAlign: TextAlign.center,
// //               style: const TextStyle(
// //                 color: Colors.white,
// //                 fontSize: 38,
// //                 fontWeight: FontWeight.w400,
// //                 fontFamily: 'BebasNeue',
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // CustomPainter to draw the magenta trapezoid shape
// // // class _MagentaShapePainter extends CustomPainter {
// // //   final Color color;

// // //   _MagentaShapePainter({required this.color});

// // //   @override
// // //   void paint(Canvas canvas, Size size) {
// // //     // Set up the paint properties
// // //     final paint = Paint()
// // //       ..color = color
// // //       ..style = PaintingStyle.fill;

// // //     // Create the path for the shape
// // //     final path = Path();
// // //     // In the original design, the shape starts below a banner.
// // //     // For this isolated view, we start from the top (y=0).
// // //     path.moveTo(0, 20); // Top-left corner
// // //     path.lineTo(size.width * 0.42, 20); // Top-right point of the shape
// // //     path.lineTo(size.width * 0.52, size.height); // Bottom-right point
// // //     path.lineTo(0, size.height); // Bottom-left corner
// // //     path.close(); // Close the path to form a shape

// // //     // Draw the path on the canvas
// // //     canvas.drawPath(path, paint);
// // //   }

// // //   @override
// // //   bool shouldRepaint(covariant CustomPainter oldDelegate) {
// // //     // Repaint only if the color changes.
// // //     return oldDelegate is! _MagentaShapePainter || oldDelegate.color != color;
// // //   }
// // // }

// // class PainterImageScreen extends StatefulWidget {
// //   const PainterImageScreen({super.key});

// //   @override
// //   _PainterImageScreenState createState() => _PainterImageScreenState();
// // }

// // class _PainterImageScreenState extends State<PainterImageScreen> {
// //   ui.Image? _image;
// //   bool _isLoading = true;

// //   final String imageUrl = 'https://images.unsplash.com/photo-1753010837210-06dfb1ffc5d7?q=80&w=2070&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D';

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadImage();
// //   }

// //   Future<void> _loadImage() async {
// //     // Load image bytes from network
// //     final Uint8List bytes = (await NetworkAssetBundle(Uri.parse(imageUrl)).load(imageUrl)).buffer.asUint8List();

// //     // Decode the bytes into a ui.Image
// //     final ui.Codec codec = await ui.instantiateImageCodec(bytes);
// //     final ui.FrameInfo frameInfo = await codec.getNextFrame();

// //     setState(() {
// //       _image = frameInfo.image;
// //       _isLoading = false;
// //     });
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.blueGrey[900],
// //       body: Center(
// //         child: Container(
// //           height: 600,
// //           color: Colors.black,
// //           child:
// //               // _isLoading
// //               //     ? const Center(child: CircularProgressIndicator())
// //               //     :
// //               //   Stack(
// //               // children: [
// //               CustomPaint(
// //             painter: _ImageShapePainter(image: _isLoading ? null : _image),
// //             size: Size.infinite,
// //             //  Column(
// //             //   children: <Widget>[
// //             //     if (!_isLoading) Center(child: const CircularProgressIndicator()),
// //             //   ],
// //             // ),
// //           ),
// //           // ],
// //           // ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // // CustomPainter that clips the canvas and draws an image
// // class _ImageShapePainter extends CustomPainter {
// //   final ui.Image? image;

// //   _ImageShapePainter({required this.image});

// //   @override
// //   void paint(Canvas canvas, Size size) async {
// //     if (image == null) {
// //       staticPaint(canvas, size);
// //     } else {
// //       imgPaint(canvas, size);
// //     }
// //   }

// //   void staticPaint(Canvas canvas, Size size) {
// //     // Set up the paint properties
// //     final paint = Paint()
// //       ..color = const Color(0xFFC81E8A)
// //       ..style = PaintingStyle.fill;

// //     // Create the path for the shape
// //     final path = Path();
// //     // In the original design, the shape starts below a banner.
// //     // For this isolated view, we start from the top (y=0).
// //     path.moveTo(0, 50); // Top-left corner
// //     path.lineTo(size.width * 0.42, 50); // Top-right point of the shape
// //     path.lineTo(size.width * 0.52, size.height); // Bottom-right point
// //     path.lineTo(0, size.height); // Bottom-left corner
// //     path.close(); // Close the path to form a shape

// //     // Draw the path on the canvas
// //     canvas.drawPath(path, paint);
// //   }

// //   void imgPaint(Canvas canvas, Size size) {
// //     // Define the path, same as before
// //     final path = Path();
// //     path.moveTo(0, 50); // Top-left corner
// //     path.lineTo(size.width * 0.35, 50); // Top-right point of the shape
// //     path.lineTo(size.width * 0.45, size.height);
// //     path.lineTo(0, size.height);
// //     path.close();

// //     // Clip the canvas to the path. Any drawing after this will be confined to the path.
// //     canvas.clipPath(path);

// //     // Now, draw the image. We use drawImageRect to make it "cover" the area.
// //     final paint = Paint()..filterQuality = FilterQuality.high;

// //     // Define the source rectangle (the entire image)
// //     final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
// //     // Define the destination rectangle (the entire canvas area)
// //     final dst = Rect.fromLTWH(0, 0, size.width, size.height);

// //     // The canvas.drawImageRect call with BoxFit.cover logic
// //     canvas.drawImageRect(image!, src, dst, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant _ImageShapePainter oldDelegate) {
// //     // Repaint only if the image has changed.
// //     return image != oldDelegate.image;
// //   }
// // }

// // // CustomPainter that clips the canvas and draws an image
// // class _ImageShapePainter2 extends CustomPainter {
// //   final ui.Image? image;

// //   _ImageShapePainter2({required this.image});

// //   @override
// //   void paint(Canvas canvas, Size size) async {
// //     if (image == null) {
// //       staticPaint(canvas, size);
// //     } else {
// //       imgPaint(canvas, size);
// //     }
// //   }

// //   void staticPaint(Canvas canvas, Size size) {
// //     // Set up the paint properties
// //     final paint = Paint()
// //       ..color = const Color(0xFFC81E8A)
// //       ..style = PaintingStyle.fill;

// //     // Create the path for the shape
// //     final path = Path();
// //     // In the original design, the shape starts below a banner.
// //     // For this isolated view, we start from the top (y=0).
// //     path.moveTo(0, 50); // Top-left corner
// //     path.lineTo(size.width * 0.42, 50); // Top-right point of the shape
// //     path.lineTo(size.width * 0.52, size.height); // Bottom-right point
// //     path.lineTo(0, size.height); // Bottom-left corner
// //     path.close(); // Close the path to form a shape

// //     // Draw the path on the canvas
// //     canvas.drawPath(path, paint);
// //   }

// //   void imgPaint(Canvas canvas, Size size) {
// //     // Define the path, same as before
// //     final path = Path();
// //     path.moveTo(0, 50); // Top-left corner
// //     path.lineTo(size.width * 0.42, 50); // Top-right point of the shape
// //     path.lineTo(size.width * 0.52, size.height);
// //     path.lineTo(0, size.height);
// //     path.close();

// //     // Clip the canvas to the path. Any drawing after this will be confined to the path.
// //     canvas.clipPath(path);

// //     // Now, draw the image. We use drawImageRect to make it "cover" the area.
// //     final paint = Paint()..filterQuality = FilterQuality.high;

// //     // Define the source rectangle (the entire image)
// //     final src = Rect.fromLTWH(0, 0, image!.width.toDouble(), image!.height.toDouble());
// //     // Define the destination rectangle (the entire canvas area)
// //     final dst = Rect.fromLTWH(0, 0, size.width, size.height);

// //     // The canvas.drawImageRect call with BoxFit.cover logic
// //     canvas.drawImageRect(image!, src, dst, paint);
// //   }

// //   @override
// //   bool shouldRepaint(covariant _ImageShapePainter oldDelegate) {
// //     // Repaint only if the image has changed.
// //     return image != oldDelegate.image;
// //   }
// // }

// // //==============================================================================
// // // The Main Purple Panel Widget
// // // This widget creates the custom shape and lays out all the text content.
// // //==============================================================================
// // class PurpleTiltedPanel extends StatelessWidget {
// //   const PurpleTiltedPanel({Key? key}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     // The ClipPath widget uses a custom clipper to create the unique tilted shape.
// //     return ClipPath(
// //       clipper: TiltedPanelClipper(tilt: 0.15),
// //       child: Container(
// //         color: const Color(0xFF6A2C91), // The main purple color
// //         padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 25),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             // Album Title
// //             Text(
// //               'PARTY IN THE\nPURPLE RAIN',
// //               style: GoogleFonts.oswald(
// //                 color: Colors.white,
// //                 fontSize: 32,
// //                 fontWeight: FontWeight.w400,
// //                 height: 1.2,
// //               ),
// //             ),
// //             const Spacer(flex: 2),

// //             // Photo Placeholder
// //             const PhotoPlaceholder(
// //               number: '2',
// //               color: Color(0xFF4C1F6A), // Darker purple for the circle
// //             ),
// //             const Spacer(flex: 3),

// //             // Artist Name
// //             Text(
// //               'Willie “Dude” MacDude\nJumpin’ Joe Jumpster',
// //               style: GoogleFonts.lato(
// //                 color: Colors.white,
// //                 fontSize: 16,
// //                 height: 1.4,
// //               ),
// //             ),
// //             const Spacer(flex: 2),

// //             // Record Label Logo
// //             const SparktoneLogo(label: 'Sparktone'),
// //             const SizedBox(height: 10),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

// // //==============================================================================
// // // Custom Clipper for the Tilted Shape
// // // This class defines the geometry of the panel.
// // //==============================================================================
// // class TiltedPanelClipper extends CustomClipper<Path> {
// //   final double tilt;

// //   TiltedPanelClipper({this.tilt = 0.1});

// //   @override
// //   Path getClip(Size size) {
// //     final path = Path();
// //     // Path creates a trapezoid shape that leans to the right.
// //     path.moveTo(size.width * tilt, 0); // Top-left corner, indented
// //     path.lineTo(size.width, 0); // Top-right corner
// //     path.lineTo(size.width - (size.width * tilt), size.height); // Bottom-right
// //     path.lineTo(0, size.height); // Bottom-left corner
// //     path.close();
// //     return path;
// //   }

// //   @override
// //   bool shouldReclip(CustomClipper<Path> oldClipper) => false;
// // }

// // //==============================================================================
// // // Helper Widgets for Content
// // //==============================================================================

// // /// The circular placeholder for "PHOTO 2".
// // class PhotoPlaceholder extends StatelessWidget {
// //   final String number;
// //   final Color? color;

// //   const PhotoPlaceholder({Key? key, required this.number, this.color}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return Container(
// //       width: 80,
// //       height: 80,
// //       decoration: BoxDecoration(
// //         color: color,
// //         shape: BoxShape.circle,
// //       ),
// //       child: Center(
// //         child: Text(
// //           'PHOTO\n$number',
// //           textAlign: TextAlign.center,
// //           style: GoogleFonts.lato(
// //             color: Colors.white,
// //             fontSize: 18,
// //             fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //       ),
// //     );
// //   }
// // }

// // /// A widget to represent the "Sparktone RECORDS" logo.
// // class SparktoneLogo extends StatelessWidget {
// //   final String label;
// //   const SparktoneLogo({Key? key, required this.label}) : super(key: key);

// //   @override
// //   Widget build(BuildContext context) {
// //     return Column(
// //       crossAxisAlignment: CrossAxisAlignment.start,
// //       children: [
// //         Text(
// //           label,
// //           style: GoogleFonts.kalam(
// //             color: Colors.white,
// //             fontSize: 26,
// //             fontWeight: FontWeight.bold,
// //           ),
// //         ),
// //         Text(
// //           'RECORDS',
// //           style: GoogleFonts.lato(
// //             color: Colors.white,
// //             fontSize: 10,
// //             letterSpacing: 1.5,
// //           ),
// //         ),
// //         Container(
// //           width: 80,
// //           height: 2,
// //           color: Colors.white,
// //         ),
// //       ],
// //     );
// //   }
// // }

