import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:myapp/data/expenseslist.dart';
import 'package:myapp/pages/homepage.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? profileImage;
  List<Map<String, dynamic>> login = [];
  final ImagePicker picker = ImagePicker();
  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        profileImage = File(image.path);
      });
    }
  }

  void removeImage() {
    setState(() {
      profileImage = null;
    });
  }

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
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
              icon: Icon(Icons.arrow_back, size: 30),
            ),
            Text('Profile', style: TextStyle(fontSize: 23)),
          ],
        ),
      ),
      body: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'add') {
                pickImage();
              } else if (value == 'remove') {
                removeImage();
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'add',
                child: Row(
                  children: [
                    Icon(Icons.add_a_photo),
                    SizedBox(width: 10),
                    Text('Add Image'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'remove',
                child: Row(
                  children: [
                    Icon(Icons.delete, color: Colors.grey),
                    SizedBox(width: 10),
                    Text('Remove Image'),
                  ],
                ),
              ),
            ],
            child: CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: profileImage != null
                  ? FileImage(profileImage!)
                  : null,
              child: profileImage == null
                  ? Icon(Icons.account_circle, size: 100, color: Colors.grey)
                  : null,
            ),
          ),
           Divider(thickness: 1, color: Colors.black),
          ValueListenableBuilder(
            valueListenable: logindetails,
            builder: (context, login, child) {
              return Column(
                children: [
                  Text(
                    'Name:',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w100,
                      color: Colors.grey,
                    ),
                  ),
                  Divider(thickness: 1, color: Colors.grey),
                  Text(
                    'Email:',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w100,
                      color: Colors.grey,
                    ),
                  ),
                  Divider(thickness: 1, color: Colors.grey),
                  Row(
                    children: [
                      Icon(Icons.logout, size: 30, color: Colors.red),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          'Logout',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w100,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Divider(thickness: 1, color: Colors.grey),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
