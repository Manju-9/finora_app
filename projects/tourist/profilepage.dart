import 'package:flutter/material.dart';

class Profilepage extends StatelessWidget {
  const Profilepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: const Center(
        child: Column(
          children: [
            Icon(Icons.person_rounded, size: 100),
            Text("Profile"),
            SizedBox(
              width: 200,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'First Name',
                  hintText: 'Enter your first name',
                ),
              ),
            ),
            SizedBox(
              width: 200,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Last Name',
                  hintText: 'Enter your last name',
                ),
              ),
            ),
            SizedBox(
              width: 200,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Email',
                  hintText: 'Enter your email address',
                ),
              ),
            ),
            SizedBox(
              width: 200,
              height: 50,
              child: TextField(
                decoration: InputDecoration(
                  labelText: 'Phone',
                  hintText: 'Enter your phone number',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
