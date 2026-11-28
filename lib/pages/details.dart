// import 'package:flutter/material.dart';

// class ProfilePage extends StatelessWidget {
//   const ProfilePage({
//     super.key,
//     required this.isDarkMode,
//     required this.onThemeChanged,
//   });
//   final bool isDarkMode;
//   final ValueChanged<bool> onThemeChanged;
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Column(
//             children: [
//               Container(height: 250, width: 500, color: Colors.deepPurple[200]),
//               Expanded(child: Container(color: Colors.white)),
//             ],
//           ),
//           Positioned(
//             top: 180,
//             right: 120,
//             left: 120,
//             child: Center(
//               child: Container(
//                 height: 150,
//                 width: 150,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   border: Border.all(color: Colors.white, width: 5),
//                   image: DecorationImage(
//                     image: AssetImage('assets/photos/profile.jpg'),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//             ),
//           ),
//           Positioned.fill(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: const EdgeInsets.only(top: 330, left: 35, right: 35),
//                 child: Column(
//                   children: [
//                     Text(
//                       'Rose',
//                       style: TextStyle(
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Row(
//                       children: [
//                         Text(
//                           'Phone:',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w100,
//                           ),
//                         ),
//                         const Spacer(),
//                         Text(
//                           '0123-456-789',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w100,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Row(
//                       children: [
//                         Text(
//                           'Mail:',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w100,
//                           ),
//                         ),
//                         const Spacer(),
//                         Text(
//                           'rose@gmail.com',
//                           style: TextStyle(
//                             fontSize: 13,
//                             fontWeight: FontWeight.w100,
//                           ),
//                         ),
//                       ],
//                     ),
//                     Divider(thickness: 1),
//                     ListTile(
//                       contentPadding: EdgeInsets.zero,
//                       leading: Icon(Icons.nightlight_round_rounded),
//                       title: Text('Dark Mode', style: TextStyle(fontSize: 20)),
//                       trailing: Switch(
//                         value: isDarkMode,
//                         onChanged: onThemeChanged,
//                       ),
//                     ),
//                     Divider(thickness: 1),
//                     ListTile(
//                       contentPadding: EdgeInsets.zero,
//                       leading: Icon(Icons.person),
//                       title: Text(
//                         'Profile details',
//                         style: TextStyle(fontSize: 20),
//                       ),
//                     ),
//                     Divider(thickness: 1),
//                     ListTile(
//                       contentPadding: EdgeInsets.zero,
//                       leading: Icon(Icons.settings),
//                       title: Text('Settings', style: TextStyle(fontSize: 20)),
//                     ),
//                     Divider(thickness: 1),
//                     ListTile(
//                       contentPadding: EdgeInsets.zero,
//                       leading: Icon(Icons.logout),
//                       title: Text('Log out', style: TextStyle(fontSize: 20)),
//                     ),
//                     Divider(thickness: 1),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:myapp/pages/details.dart';

// void main() {
//   runApp(const MyApp());
// }

// class MyApp extends StatefulWidget {
//   const MyApp({super.key});

//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   bool isDarkMode = false;
//   void toggledarkmode(bool value) {
//     setState(() {
//       isDarkMode = value;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         brightness: Brightness.light,
//         scaffoldBackgroundColor: Colors.white,
//         appBarTheme: AppBarTheme(
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.black,
//         )
//       ),
//       darkTheme: ThemeData(
//         brightness: Brightness.dark,
//         scaffoldBackgroundColor: Colors.black,
//         appBarTheme: AppBarTheme(
//           backgroundColor: Color(0xFF121212),
//         )
//       ),
//       themeMode: isDarkMode?ThemeMode.dark:ThemeMode.light,
//       home: ProfilePage(
//         isDarkMode:isDarkMode,
//         onThemeChanged: toggledarkmode
//       )
//     );
//   }
// }
