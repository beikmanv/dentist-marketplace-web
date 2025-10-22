// lib/features/laborg/laboratory_home_screen.dart
import 'package:flutter/material.dart';
// Later: routes to Incoming Requests, Case Board

class LabHomeScreen extends StatelessWidget {
  const LabHomeScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laboratory Home')),
      body: const Center(child: Text('Incoming Requests / Case Board (M1 stubs)')),
    );
  }
}
