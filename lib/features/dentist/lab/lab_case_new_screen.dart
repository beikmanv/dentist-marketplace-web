import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/providers.dart';
import '../../../data/models.dart';

class LabCaseNewScreen extends ConsumerStatefulWidget {
  final String labId;
  const LabCaseNewScreen({super.key, required this.labId});

  @override
  ConsumerState<LabCaseNewScreen> createState() => _LabCaseNewScreenState();
}

class _LabCaseNewScreenState extends ConsumerState<LabCaseNewScreen> {
  final _typeCtrl = TextEditingController();
  final _teethCtrl = TextEditingController();
  final _shadeCtrl = TextEditingController();
  double _maxDistanceKm = 20;

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(currentUserProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Create Lab Case')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: _typeCtrl, decoration: const InputDecoration(labelText: 'Case Type')),
            const SizedBox(height: 8),
            TextField(controller: _teethCtrl, decoration: const InputDecoration(labelText: 'Tooth Numbers')),
            const SizedBox(height: 8),
            TextField(controller: _shadeCtrl, decoration: const InputDecoration(labelText: 'Shade')),
            const Spacer(),
            Row(
              children: [
                ChoiceChip(label: const Text('20 km'), selected: _maxDistanceKm == 20, onSelected: (_) => setState(() => _maxDistanceKm = 20)),
                const SizedBox(width: 8),
                ChoiceChip(label: const Text('City'), selected: _maxDistanceKm == 50, onSelected: (_) => setState(() => _maxDistanceKm = 50)),
                const SizedBox(width: 8),
                ChoiceChip(label: const Text('Nationwide'), selected: _maxDistanceKm == 9999, onSelected: (_) => setState(() => _maxDistanceKm = 9999)),
                const Spacer(),
                ElevatedButton(
                  onPressed: user == null ? null : () {
                    ref.read(repoProvider).createDirectLabRequest(
                      dentistId: user.id,
                      labId: widget.labId,
                      maxDistanceKm: _maxDistanceKm,
                    );
                    Navigator.of(context).popUntil((r) => r.isFirst);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Lab case created (accepted by chosen laboratory)')),
                    );
                  },
                  child: const Text('Send to Lab'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
