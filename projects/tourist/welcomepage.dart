// import 'package:flutter/material.dart';
// import 'package:myapp/pages/frontpage.dart';

// class WelcomePage extends StatefulWidget {
//   const WelcomePage({super.key});

//   @override
//   State<WelcomePage> createState() => _WelcomePageState();
// }

// class _WelcomePageState extends State<WelcomePage> {
//   bool isSkipHovering = false;
//   bool isNextHovering = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFFF7F9FC),

//       appBar: AppBar(backgroundColor: Colors.transparent, elevation: 0),

//       body: Center(
//         child: SingleChildScrollView(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               const SizedBox(height: 10),

//               // Image Section
//               Container(
//                 height: 300,
//                 width: 350,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(25),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withValues(alpha: 0.15),
//                       blurRadius: 15,
//                       offset: const Offset(0, 8),
//                     ),
//                   ],
//                 ),
//                 child: ClipRRect(
//                   borderRadius: BorderRadius.circular(25),
//                   child: PageView(
//                     children: [
//                       Image.asset("assets/photos/1.jpg", fit: BoxFit.cover),
//                       Image.asset("assets/photos/2.jpg", fit: BoxFit.cover),
//                       Image.asset("assets/photos/3.jpg", fit: BoxFit.cover),
//                       Image.asset("assets/photos/4.jpg", fit: BoxFit.cover),
//                     ],
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // Heading
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 25),
//                 child: Text(
//                   "Travel AnyWhere In This World Without Any Hassel",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 24,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFF172033),
//                     height: 1.3,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 15),

//               // Description
//               const Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 40),
//                 child: Text(
//                   "One app for all your travel needs — discover new places, plan your journey, find the best stays and routes, and travel the world without the hassle.",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 13,
//                     fontWeight: FontWeight.normal,
//                     color: Color(0xFF667085),
//                     height: 1.6,
//                   ),
//                 ),
//               ),

//               const SizedBox(height: 30),

//               // Buttons
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   // Skip Button
//                   MouseRegion(
//                     onEnter: (_) {
//                       setState(() {
//                         isSkipHovering = true;
//                       });
//                     },
//                     onExit: (_) {
//                       setState(() {
//                         isSkipHovering = false;
//                       });
//                     },
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isSkipHovering
//                             ? Colors.blueAccent
//                             : Colors.white,
//                         foregroundColor: Colors.black,
//                         elevation: isSkipHovering ? 5 : 2,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 25,
//                           vertical: 14,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       onPressed: () {},
//                       child: Text(
//                         "<- Skip",
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color: isSkipHovering ? Colors.white : Colors.black,
//                         ),
//                       ),
//                     ),
//                   ),

//                   // Next Button
//                   MouseRegion(
//                     onEnter: (_) {
//                       setState(() {
//                         isNextHovering = true;
//                       });
//                     },
//                     onExit: (_) {
//                       setState(() {
//                         isNextHovering = false;
//                       });
//                     },
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: isNextHovering
//                             ? Colors.blueAccent
//                             : Colors.white,
//                         foregroundColor: Colors.black,
//                         elevation: isNextHovering ? 5 : 2,
//                         padding: const EdgeInsets.symmetric(
//                           horizontal: 25,
//                           vertical: 14,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       onPressed: () {
//                         MaterialPageRoute route = MaterialPageRoute(
//                           builder: (context) => const FrontPage(),
//                         );
//                         Navigator.push(context, route);
//                       },
//                       child: Text(
//                         "Next ->",
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontWeight: FontWeight.bold,
//                           color: isNextHovering ? Colors.white : Colors.black,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 25),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
