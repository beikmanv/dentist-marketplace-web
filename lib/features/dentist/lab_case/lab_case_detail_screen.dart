// lib/features/lab_case/lab_case_detail_screen.dart
import 'package:flutter/material.dart';
class LabCaseDetailScreen extends StatelessWidget {
  final String caseId;
  const LabCaseDetailScreen({super.key, required this.caseId});
  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: const Text('Lab Case Detail')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          Text('Status: Requested → Accepted → Completed'),
          SizedBox(height: 12),
          Text('Map (mock) goes here'),
          SizedBox(height: 12),
          Text('Open Chat button (navigates to chat)'),
        ],
      ),
    );
  }
}