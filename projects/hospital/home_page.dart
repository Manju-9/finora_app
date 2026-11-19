// import 'package:flutter/material.dart';
// import 'package:myapp/widget/health_needs.dart';
// import 'package:myapp/widget/nearby_doctors.dart';
// import 'package:myapp/widget/upcoming_card.dart';

// class HomePage extends StatelessWidget {
//   const HomePage({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const Text("Hi, Manju"),
//             Text(
//               "How you are feeling today?",
//               style: Theme.of(context).textTheme.bodySmall,
//             ),
//           ],
//         ),
//         actions: [
//           IconButton(
//             onPressed: () {},
//             icon: const Icon(Icons.notifications_outlined),
//           ),
//           IconButton(onPressed: () {}, icon: const Icon(Icons.search)),
//         ],
//       ),
//       body: ListView(
//         padding: EdgeInsets.all(14),
//         children: [
//           UpcomingCard(),
//           SizedBox(height: 20),
//           Text(
//             "Health Needs",
//             style: Theme.of(context).textTheme.headlineLarge,
//           ),
//           SizedBox(height: 15),
//           HealthNeeds(),
//           SizedBox(height: 15),
//           Text(
//             "Nearby Doctor",
//             style: Theme.of(context).textTheme.headlineLarge,
//           ),
//           SizedBox(height: 15,),
//           NearbyDoctors(),
//         ],
//       ),
//       bottomNavigationBar: BottomNavigationBar(
//         type: BottomNavigationBarType.fixed,
//         showSelectedLabels: false,
//         showUnselectedLabels: false,
//         items: [
//           BottomNavigationBarItem(
//             icon: Icon(Icons.home_outlined),
//             label: "Home",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.calendar_today_outlined),
//             label: "Calender",
//           ),
//           BottomNavigationBarItem(
//             icon: Icon(Icons.chat_bubble_outline),
//             label: "Chats",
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
