// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:myapp/pages/signin.dart';

// class LoginPage extends StatelessWidget {
//   const LoginPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(
//           'Finora',
//           style: TextStyle(
//             fontSize: 24,
//             fontWeight: FontWeight.bold,
//             fontStyle: FontStyle.italic,
//             color: Colors.white,
//           ),
//         ),
//         backgroundColor: Colors.blueAccent,
//         actions: [
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.white,
//               padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//             ),
//             onPressed: () {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (context) => const SigninPage()),
//               );
//             },
//             child: Text(
//               'Signup',
//               style: TextStyle(
//                 fontSize: 18,
//                 color: Colors.blueAccent,
//                 backgroundColor: Colors.white,
//               ),
//             ),
//           ),
//         ],
//       ),
//       body: Center(
//         child: Column(
//           children: [
//             Text(
//               'Welcome to Finora!',
//               style: TextStyle(
//                 fontSize: 24,
//                 color: Colors.blueAccent,
//                 fontWeight: FontWeight.bold,
//                 fontStyle: FontStyle.italic,
//               ),
//             ),
//             Lottie.asset('assets/photos/login.json', width: 600, height: 600),
//             ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.blueAccent,
//                 padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//               ),
//               onPressed: () {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (context) => const SigninPage()),
//                 );
//               },
//               child: Text(
//                 'Login',
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: Colors.white,
//                   backgroundColor: Colors.blueAccent,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
