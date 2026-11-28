import 'package:flutter/material.dart';
import 'package:myapp/pages/adding.dart';
import 'package:myapp/pages/login.dart';
import 'package:myapp/pages/overview.dart';
import 'package:myapp/pages/profile.dart';
import 'package:myapp/widget/balance.dart';
import 'package:myapp/widget/transaction.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginPage()),
                );
              },
              icon: Icon(Icons.arrow_back),
            ),
            ClipOval(
              child: Image(
                image: AssetImage('assets/photos/profile.jpg'),
                height: 50,
                width: 50,
                fit: BoxFit.cover,
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Finora",
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: const Color.fromARGB(255, 60, 105, 124),
                  ),
                ),
                Text(
                  'Welcome to Finora!',
                  style: TextStyle(
                    fontSize: 10,
                    fontStyle: FontStyle.italic,
                    color: const Color.fromARGB(255, 46, 56, 60),
                  ),
                ),
              ],
            ),
            SizedBox(width: 20),
          ],
        ),
        actions: [
          Center(child: Icon(Icons.notifications_outlined, size: 30)),
          SizedBox(width: 10),
          Center(child: Icon(Icons.search_outlined, size: 30)),
          SizedBox(width: 10),
          Center(child: Icon(Icons.settings, size: 30)),
          SizedBox(width: 10),
        ],
      ),

      body: ListView(
        children: [
          BalanceWidget(),
          SizedBox(height: 20),
          TransactionWidget(),
          SizedBox(height: 20),
          AddingPage(),
          SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  OverviewPage(),
                  AddingPage(),
                  ProfilePage(),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        // showSelectedLabels: false,
        // showUnselectedLabels: false,
        currentIndex: 0,
        onTap: (value) {
          if (value == 0) {
            return;
          } else if (value == 1) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => OverviewPage()),
            );
          } else if (value == 2) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => AddingPage()),
            );
          } else if (value == 3) {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => ProfilePage()),
            );
          }
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Overview',
          ),
          BottomNavigationBarItem(
            icon: Icon(
              Icons.add_circle_rounded,
              size: 30,
            ),
            label: 'Add',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ), // Add other widgets here
    );
  }
}
