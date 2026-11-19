import 'package:flutter/material.dart';

class Locationpage extends StatelessWidget {
  const Locationpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Location'),
      ),
      body: const Center(
        child: Text('Location Page'),
      ),
    );
  }
}