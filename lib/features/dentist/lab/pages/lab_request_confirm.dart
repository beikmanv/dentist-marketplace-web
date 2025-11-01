import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

import '../../../../core/providers.dart';
import '../../../../data/models.dart';
import '../../../../core/app_actions.dart';

class LabRequestConfirmPage extends ConsumerStatefulWidget {
  const LabRequestConfirmPage({super.key, required this.labId});
  final String labId;

  @override
  ConsumerState<LabRequestConfirmPage> createState() =>
      _LabRequestConfirmPageState();
}

class _LabRequestConfirmPageState extends ConsumerState<LabRequestConfirmPage> {
  final noteCtrl = TextEditingController();
  double _pickupInHours = 2;

  @override
  Widget build(BuildContext context) {
    final repo = ref.watch(repoProvider);
    final user = ref.watch(currentUserProvider)!;

    final labMatches = repo.users.where((u) => u.id == widget.labId);
    if (labMatches.isEmpty) {
      return Scaffold(
        appBar: AppBar(
          title: Text('labs.title'.tr()),
          actions: appActions(context, ref, includeInbox: true, includeMap: true, includeChat: true),
        ),
        body: Center(child: Text('labs.empty'.tr())),
      );
    }
    final lab = labMatches.first;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
        title: Text('labs.confirmTitle'.tr()),              // e.g. "Confirm Laboratory"
        actions: appActions(context, ref, includeInbox: true, includeMap: true, includeChat: true),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            leading: const Icon(Icons.science_outlined),
            title: Text(lab.name),
            subtitle: Text('★ ${lab.rating.toStringAsFixed(1)}'),
          ),
          const Divider(height: 24),
          Text('labs.caseNotes'.tr()),                      // "Case notes"
          const SizedBox(height: 8),
          TextField(
            controller: noteCtrl,
            minLines: 3,
            maxLines: 6,
            decoration: InputDecoration(
              border: const OutlineInputBorder(),
              hintText: 'labs.caseNotesHint'.tr(),          // "Shade, tooth #, pickup details..."
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Text('labs.pickupIn'.tr()),                   // "Pickup in"
              const SizedBox(width: 12),
              Expanded(
                child: Slider(
                  value: _pickupInHours,
                  min: 0.5,
                  max: 24,
                  divisions: 47,
                  label: '${_pickupInHours.toStringAsFixed(1)} h',
                  onChanged: (v) => setState(() => _pickupInHours = v),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          FilledButton.icon(
            icon: const Icon(Icons.check),
            label: Text('labs.createRequest'.tr()),         // "Create Request"
            onPressed: () {
              // NOTE: For lab flow you ideally want a LABWORK request.
              // If your MockRepo already has `createDirectLabRequest(..., note: ...)`, use that.
              // Temporary: use materials request with a synthetic item so note is saved.
              final id = repo.createMaterialsRequest(
                dentistId: user.id,
                items: [
                  MaterialItem('lab-${lab.id}', 'Laboratory Case for ${lab.name}'),
                ],
                maxDistanceKm: 0,
                note: noteCtrl.text.trim(),
              );

              final backTo = GoRouterState.of(context).uri.toString();
              context.push('/request/$id', extra: {'backTo': backTo});
            },
          ),
        ],
      ),
    );
  }
}