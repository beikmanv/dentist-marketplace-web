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
  ConsumerState<LabRequestConfirmPage> createState() => _LabRequestConfirmPageState();
}

class _LabRequestConfirmPageState extends ConsumerState<LabRequestConfirmPage> {
  final noteCtrl = TextEditingController();
  double _pickupInHours = 2.0;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    debugPrint('🟦 [LabConfirm] opened → labId=${widget.labId}');
  }

  @override
  void dispose() {
    noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // 1) Firebase auth stream (defined in providers.dart)
    final authAsync = ref.watch(firebaseUserProvider);

    return authAsync.when(
      loading: () {
        debugPrint('🟪 [LabConfirm] build → user=loading');
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      },
      error: (e, st) {
        debugPrint('❌ [LabConfirm] auth load error: $e');
        return Scaffold(
          appBar: AppBar(leading: const BackButton()),
          body: Center(child: Text('Error: $e')),
        );
      },
      data: (fbUser) {
        final userLog = fbUser == null ? 'null' : '${fbUser.uid}/${fbUser.email}';
        debugPrint('🟪 [LabConfirm] build → firebaseUser=$userLog');

        if (fbUser == null) {
          return Scaffold(
            appBar: AppBar(leading: const BackButton()),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock_outline, size: 48),
                    const SizedBox(height: 12),
                    Text('auth.required'.tr()),
                    const SizedBox(height: 8),
                    Text(
                      'Please sign in to create a lab request.',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: () => context.go('/auth'),
                      child: Text('auth.signIn'.tr()),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        // 2) Optional UI label for the chosen lab (no repo dependency)
        final end = widget.labId.length < 6 ? widget.labId.length : 6;
        final labShort = 'Lab ${widget.labId.substring(0, end)}';

        return Scaffold(
          appBar: AppBar(
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => context.pop(),
            ),
            title: Text('labs.confirmTitle'.tr()),
            actions: appActions(
              context,
              ref,
              includeInbox: true,
              includeMap: true,
              includeChat: true,
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              ListTile(
                leading: const Icon(Icons.science_outlined),
                title: Text(labShort),
                subtitle: Text(widget.labId),
              ),
              const Divider(height: 24),
              Text('labs.caseNotes'.tr()),
              const SizedBox(height: 8),
              TextField(
                controller: noteCtrl,
                minLines: 3,
                maxLines: 6,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  hintText: 'labs.caseNotesHint'.tr(),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Text('labs.pickupIn'.tr()),
                  const SizedBox(width: 12),
                  Flexible(
                    fit: FlexFit.loose,
                    child: Slider(
                      value: _pickupInHours,
                      min: 0.5,
                      max: 72,
                      divisions: 143,
                      label: '${_pickupInHours.toStringAsFixed(1)} h',
                      onChanged: (v) => setState(() => _pickupInHours = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                icon: _submitting
                    ? const SizedBox(
                        height: 18,
                        width: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.check),
                label: Text(
                  _submitting ? 'common.pleaseWait'.tr() : 'labs.createRequest'.tr(),
                ),
                onPressed: _submitting
                    ? null
                    : () async {
                        debugPrint(
                          '🟪 [LabConfirm] submit tap → dentistId=${fbUser.uid} labId=${widget.labId}',
                        );

                        final labId = widget.labId;
                        if (labId.isEmpty) {
                          debugPrint('❌ [LabConfirm] empty labId');
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Invalid laboratory.')),
                          );
                          return;
                        }

                        const maxDistanceKm = 20.0; // MVP default
                        final note = noteCtrl.text.trim();
                        final pickupEtaHours = _pickupInHours.clamp(1.0, 72.0).round();

                        debugPrint(
                          '🧪 [LabConfirm] creating → dentist=${fbUser.uid} lab=$labId maxKm=$maxDistanceKm etaH=$pickupEtaHours note="${note.isEmpty ? '-' : note}"',
                        );

                        setState(() => _submitting = true);
                        try {
                          final repo = ref.read(repoProvider);
                          final requestId = await repo.createDirectLabRequest(
                            dentistId: fbUser.uid,
                            labId: labId,
                            maxDistanceKm: maxDistanceKm,
                            note: note.isEmpty ? null : note,
                            pickupEtaHours: pickupEtaHours,
                          );

                          debugPrint('✅ [LabConfirm] created: $requestId');
                          if (!mounted) return;
                          final backTo = GoRouterState.of(context).uri.toString();
                          context.push('/request/$requestId', extra: {'backTo': backTo});
                        } catch (e, st) {
                          debugPrint('❌ [LabConfirm] createDirectLabRequest failed: $e\n$st');
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text('Create failed: $e')),
                            );
                          }
                        } finally {
                          if (mounted) setState(() => _submitting = false);
                        }
                      },
              ),
            ],
          ),
        );
      },
    );
  }
}