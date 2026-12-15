import 'package:flutter/material.dart';
import 'dart:io';
import 'package:image_picker/image_picker.dart';

import 'package:myapp/pages/homepage.dart';
import 'package:myapp/pages/login.dart';

class ProfilePage extends StatefulWidget {
  final String name;
  final String email;
  final String phone;
  const ProfilePage({
    super.key,
    required this.name,
    required this.email,
    required this.phone,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  File? profileImage;

  final ImagePicker picker = ImagePicker();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  @override
  void initState() {
    super.initState();
    nameController.text = widget.name;
    emailController.text = widget.email;
    phoneController.text = widget.phone;
  }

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
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text(
        'profile',
        style: TextStyle(fontSize: 23),
        
      )
      leading: IconButton(
        onPressed: () {
          Navigator.pushReplacement(context,
                                    MaterialPageRouter(
                                      builder: (context) => HomePage(
                                        name: widget.name,
                                        email: widget.email,
                                        phone: widget.phone,
                                      )
                                      )
                                    );
        },
        icon: const Icon(Icons.arrow_back,size:30)
        ),
      );
  }
Widget _buildLogoutButton() {
  return Align(
    alignment: Alignment.centerLeft,
    child: TextButton.icon(
      onPressed: () {
        NAvigator.pushReplacement(
          context,MaterialPageRoute(
            builder: (context) => LoginPage(),
          )
        );
      }
      icon: const Icon(Icons.logout_outlined,size: 25,color: Colors.red,)
      label: const Text(
          'Logout',
          style: TextStyle(
            fontSize: 20,
            color: Colors.red,
          ),
        ),
    )
  );
}
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            // Profile Image
            ProfileImagePicker(
              profileImage: profileImage,
              onPickImage: pickImage,
              onRemoveImage: removeImage,
            ),

             ProfileDetailsForm(
              nameController: nameController,
              emailController: emailController,
              phoneController: phoneController,
            ),

            const SizedBox(height: 40),

            _buildLogoutButton(),
          ],
        ),
      ),
    );
  }
}
      class ProfileImagePicker extends StatelessWidget {
  final File? profileImage;
  final VoidCallback onPickImage;
  final VoidCallback onRemoveImage;

  const ProfileImagePicker({
    super.key,
    required this.profileImage,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  @override
  Widget build(BuildContext context) {
            return PopupMenuButton<String>(
              onSelected: (value) {
                if (value == 'add') {
                  pickImage();
                } else if (value == 'remove') {
                  removeImage();
                }
              },

              itemBuilder: (context) => [
                const PopupMenuItem(
                  value: 'add',
                  child: Row(
                    children: [
                      Icon(Icons.add_a_photo),
                      SizedBox(width: 10),
                      Text('Add Image'),
                    ],
                  ),
                ),

                const PopupMenuItem(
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
                    ? const Icon(
                        Icons.account_circle,
                        size: 100,
                        color: Colors.grey,
                      )
                    : null,
              ),
            );
  }
      }

            const SizedBox(height: 30),
class ProfileDetailsForm extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;

  const ProfileDetailsForm({
    super.key,
    required this.nameController,
    required this.emailController,
    required this.phoneController,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
            // Name
      children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Email
            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                prefixIcon: Icon(Icons.email),
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            // Phone
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Phone',
                prefixIcon: Icon(Icons.phone),
                border: OutlineInputBorder(),
              ),
            ),

            // Logout
           
          ],
    );
  }
}
