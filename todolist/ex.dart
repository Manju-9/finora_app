// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:myapp/pages/home_page.dart';

// class ToDo extends StatefulWidget {
//   const ToDo({super.key});

//   @override
//   State<ToDo> createState() => _ToDoState();
// }

// class _ToDoState extends State<ToDo> {
//   List<String> taskList = [];
//   List<bool> checkList = [];

//   @override
//   void initState() {
//     super.initState();
//     loadTasks();
//   }

//   Future<void> saveTasks() async {
//     final prefs = await SharedPreferences.getInstance();

//     await prefs.setStringList("tasks", taskList);

//     await prefs.setStringList(
//       "checks",
//       checkList.map((e) => e.toString()).toList(),
//     );
//   }

//   Future<void> loadTasks() async {
//     final prefs = await SharedPreferences.getInstance();

//     setState(() {
//       taskList = prefs.getStringList("tasks") ?? [];

//       checkList = (prefs.getStringList("checks") ?? [])
//           .map((e) => e == "true")
//           .toList();
//     });
//   }

//   void addTask() async {
//     final task = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (context) => const Addtodolist(),
//       ),
//     );

//     if (task != null && task.toString().trim().isNotEmpty) {
//       setState(() {
//         taskList.add(task.toString());
//         checkList.add(false);
//       });

//       saveTasks();
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("ToDo"),
//       ),
//       body: taskList.isEmpty
//           ? const Center(
//               child: Text("No Tasks"),
//             )
//           : ListView.builder(
//               itemCount: taskList.length,
//               itemBuilder: (context, index) {
//                 return ListTile(
//                   leading: Checkbox(
//                     value: checkList[index],
//                     onChanged: (value) {
//                       setState(() {
//                         checkList[index] = value!;
//                       });

//                       saveTasks();
//                     },
//                   ),
//                   title: Text(
//                     taskList[index],
//                     style: TextStyle(
//                       decoration: checkList[index]
//                           ? TextDecoration.lineThrough
//                           : TextDecoration.none,
//                     ),
//                   ),
//                   trailing: IconButton(
//                     icon: const Icon(Icons.delete),
//                     onPressed: () {
//                       setState(() {
//                         taskList.removeAt(index);
//                         checkList.removeAt(index);
//                       });

//                       saveTasks();
//                     },
//                   ),
//                 );
//               },
//             ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: addTask,
//         child: const Icon(Icons.add),
//       ),
//     );
//   }
// }