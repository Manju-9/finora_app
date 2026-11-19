// import 'package:flutter/material.dart';
// import 'package:myapp/data/doctors_models.dart';

// class NearbyDoctors extends StatelessWidget {
//   const NearbyDoctors({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: List.generate(nearbydoctors.length, (index) {
//         return Padding(
//           padding: const EdgeInsets.only(bottom: 18),
//           child: Row(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Container(
//                 width: 100,
//                 height: 100,
//                 decoration: BoxDecoration(
//                   color: Colors.indigo,
//                   borderRadius: BorderRadius.circular(10),
//                   image: DecorationImage(
//                     image: AssetImage(nearbydoctors[index].profile),
//                     fit: BoxFit.cover,
//                   ),
//                 ),
//               ),
//               SizedBox(width: 10),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     nearbydoctors[index].name,
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: 8),
//                   Text("General Practitioner"),
//                   SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.star_border_outlined,
//                         color: Colors.yellow[700],
//                         size: 18,
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.only(left: 4, right: 6),
//                         child: Text(
//                           nearbydoctors[index].averageReview.toString(),
//                           style: TextStyle(fontWeight: FontWeight.bold),
//                         ),
//                       ),
//                       Text("${nearbydoctors[index].totalReview} Reviews"),
//                     ],
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         );
//       }),
//     );
//   }
// }
