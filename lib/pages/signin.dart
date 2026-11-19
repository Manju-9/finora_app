// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:myapp/pages/homepage.dart';
// import 'package:myapp/pages/login.dart';

// class SigninPage extends StatefulWidget {
//   const SigninPage({super.key});
//   @override
//   State<SigninPage> createState() => _SigninPageState();
// }

// final _formKey = GlobalKey<FormState>();

// class _SigninPageState extends State<SigninPage> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: ElevatedButton(
//           onPressed: () {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(builder: (context) => LoginPage()),
//             );
//           },
//           child: Icon(Icons.arrow_back, size: 20),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Center(
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 Lottie.asset(
//                   'assets/photos/sign.json',
//                   width: 500,
//                   height: 500,
//                 ),
//                 Container(
//                   height: 60,
//                   width: 350,
//                   child: TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Enter your name',
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter your name';
//                       }
//                       return null;
//                     },
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 Container(
//                   height: 60,
//                   width: 350,
//                   child: TextFormField(
//                     decoration: InputDecoration(
//                       labelText: 'Enter your email',
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null || value.isEmpty) {
//                         return 'Please enter your email';
//                       }
//                       if (!RegExp(
//                         r'^[^@]+@[^@]+\.[^@]+$',
//                       ).hasMatch(value.trim())) {
//                         return 'Please enter a valid email';
//                       }
//                       return null;
//                     },
//                   ),
//                 ),
//                 SizedBox(height: 20),
//                 ElevatedButton(
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: const Color.fromARGB(255, 22, 74, 147),
//                     padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
//                   ),
//                   onPressed: () {
//                     if (_formKey.currentState!.validate()) {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (context) => HomePage()),
//                       );
//                     }
//                   },
//                   child: Text(
//                     'Sign in',
//                     style: TextStyle(
//                       fontSize: 20,
//                       color: Colors.white,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
