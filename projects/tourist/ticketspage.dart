import 'package:flutter/material.dart';

class Ticketspage extends StatelessWidget {
  const Ticketspage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tickets'),
      ),
      body: const Center(
        child: Text('Tickets Page'),
      ),
    );
  }
}