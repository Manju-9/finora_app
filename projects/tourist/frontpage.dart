// import 'package:flutter/material.dart';
// import 'package:myapp/pages/locationpage.dart';
// import 'package:myapp/pages/profilepage.dart';
// import 'package:myapp/pages/ticketspage.dart';
// import 'package:myapp/widget/locationbar.dart';
// import 'package:myapp/widget/recommends.dart';
// import 'package:myapp/widget/types.dart';

// class FrontPage extends StatelessWidget {
//   const FrontPage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text(
//               'Welcome, Manju!',
//               style: TextStyle(fontSize: 20),
//             ),
//             Row(
//               children: [
//                 const Icon(
//                   Icons.location_on_outlined,
//                   size: 20,
//                 ),
//                 Text(
//                   "Location",
//                   style: Theme.of(context).textTheme.bodySmall,
//                 ),
//               ],
//             ),
//           ],
//         ),

//         actions: const [
//           Icon(Icons.notifications_outlined),
//           SizedBox(width: 16),
//           Icon(Icons.search_outlined),
//           SizedBox(width: 16),
//         ],
//       ),

//       body: ListView(
//         children: [
//           LocationBar(),

//           const SizedBox(height: 20),

//           TypesWidget(),

//           const SizedBox(height: 20),

//           RecommendationWidget(recommendations: recommendation),

//           const SizedBox(height: 20),
//         ],
//       ),

//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         showSelectedLabels: false,
//         showUnselectedLabels: false,
//         currentIndex: 0,

//         onTap: (index) {
//           if (index == 0) {
//             // Already on Home page
//             return;
//           } else if (index == 1) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const Locationpage(),
//               ),
//             );
//           } else if (index == 2) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const Ticketspage(),
//               ),
//             );
//           } else if (index == 3) {
//             Navigator.pushReplacement(
//               context,
//               MaterialPageRoute(
//                 builder: (context) => const Profilepage(),
//               ),
//             );
//           }
//         },

//         items: const [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             label: "Home",
//           ),

//           BottomNavigationBarItem(
//             icon: Icon(Icons.location_on_outlined),
//             label: "Location",
//           ),

//           BottomNavigationBarItem(
//             icon: Icon(Icons.airplane_ticket_outlined),
//             label: "Tickets",
//           ),

//           BottomNavigationBarItem(
//             icon: Icon(Icons.person_outline),
//             label: "Profile",
//           ),
//         ],
//       ),
//     );
//   }
// }

// final List<Map<String, String>> recommendation = [
//   {
//     "image": "assets/photos/5.jpg",
//     "place": "St. Regis Bora Bora",
//     "location": "French Polynesia",
//     "rating": "4.8",
//   },
//   {
//     "image": "assets/photos/2.jpg",
//     "place": "Mountain View",
//     "location": "Switzerland",
//     "rating": "4.7",
//   },
//   {
//     "image": "assets/photos/3.jpg",
//     "place": "Beautiful Beach",
//     "location": "Maldives",
//     "rating": "4.9",
//   },
//   {
//     "image": "assets/photos/6.jpg",
//     "place": "Green Forest",
//     "location": "Canada",
//     "rating": "4.6",
//   },
// ];