import 'package:dental_marketplace_mvp/core/app_actions.dart';
import 'package:dental_marketplace_mvp/data/providers/app_user_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/auth_providers.dart';
import 'package:dental_marketplace_mvp/data/providers/request_item_providers.dart';
import 'package:dental_marketplace_mvp/features/requests/widgets/sign_in_prompt.dart';
import 'package:dental_marketplace_mvp/utils/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:easy_localization/easy_localization.dart';

class LabRequestConfirmPage extends ConsumerStatefulWidget {
  const LabRequestConfirmPage({super.key, required this.labId});
  final String labId;

  @override
  ConsumerState<LabRequestConfirmPage> createState() =>
      _LabRequestConfirmPageState();
}

class _LabRequestConfirmPageState extends ConsumerState<LabRequestConfirmPage> {
  @override
  Widget build(BuildContext context) {
    final authUserAsync = ref.watch(authControllerProvider);

    return authUserAsync.when(
      data: (currentUser) {
        if (currentUser == null) {
          return SignInPrompt(title: '');
        }

        final labUserAsync = ref.watch(appUserById(widget.labId));

        return labUserAsync.when(
          data: (labUser) {
            if (labUser == null) {
              return Scaffold(
                body: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.error_outline,
                        size: 72,
                        color: Colors.redAccent,
                      ),
                      const SizedBox(height: 12),
                      Text('labs.empty'.tr()),
                      const SizedBox(height: 24),
                      ElevatedButton(
                        onPressed: () => context.go('/'),
                        child: const Text('OK'),
                      ),
                    ],
                  ),
                ),
              );
            }

            final noteCtrl = TextEditingController();
            double mPickupInHours = 2.0;
            bool submitting = false;

            String tOr(String key, String fallback) {
              final s = key.tr();
              return (s == key) ? fallback : s;
            }

            Future<void> handleSubmit() async {
              if (submitting) {
                debugPrint('⚠️ [LabConfirm] duplicate tap ignored');
                return;
              }

              FocusScope.of(context).unfocus();
              setState(() => submitting = true);
              const maxDistanceKm = 20.0; // MVP default
              final note = noteCtrl.text.trim();
              final pickupEtaHours = mPickupInHours.clamp(1.0, 72.0).round();

              try {
                final controller = ref.read(
                  requestItemControllerProvider.notifier,
                );
                final requestId = await controller.requestLabwork(
                  dentistUser: currentUser,
                  labUser: labUser,
                  maxDistanceKm: maxDistanceKm,
                  note: note.isEmpty ? null : note,
                  pickupEtaHours: pickupEtaHours,
                );

                debugPrint('✅ [LabConfirm] created: $requestId');

                // Buffer for Firestore listeners to catch up (prevents "Request not found")
                await Future.delayed(const Duration(milliseconds: 900));

                if (context.mounted) {
                  context.go('request/$requestId');
                }
              } catch (e, st) {
                debugPrint(
                  '❌ [LabConfirm] createDirectLabRequest failed: $e\n$st',
                );
                if (context.mounted) {
                  showSnackBar(context, '$e');
                }
              } finally {
                if (context.mounted) setState(() => submitting = false);
              }
            }

            return Scaffold(
              appBar: AppBar(
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back),
                  onPressed: () => context.pop(),
                ),
                title: Text(
                  tOr('labs.confirmTitle', 'Confirm Laboratory Request'),
                ),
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
                    title: Text(labUser.id.substring(0, 6)),
                    subtitle: Text(labUser.id),
                  ),
                  const Divider(height: 24),
                  Text(tOr('labs.caseNotes', 'Case notes')),
                  const SizedBox(height: 8),
                  TextField(
                    controller: noteCtrl,
                    minLines: 3,
                    maxLines: 6,
                    decoration: InputDecoration(
                      border: const OutlineInputBorder(),
                      hintText: tOr(
                        'labs.caseNotesHint',
                        'Add any special instructions for the lab…',
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(tOr('labs.pickupIn', 'Pickup in (hours)')),
                      const SizedBox(width: 12),
                      Flexible(
                        fit: FlexFit.loose,
                        child: Slider(
                          value: mPickupInHours,
                          min: 0.5,
                          max: 72,
                          divisions: 143,
                          label: '${mPickupInHours.toStringAsFixed(1)} h',
                          onChanged: (v) => setState(() => mPickupInHours = v),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton.icon(
                    icon: submitting
                        ? const SizedBox(
                            height: 18,
                            width: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.check),
                    label: Text(
                      submitting
                          ? tOr('common.pleaseWait', 'Please wait…')
                          : tOr('labs.createRequest', 'Create request'),
                    ),
                    onPressed: () async => await handleSubmit(),
                  ),
                ],
              ),
            );
          },
          error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
          loading: () =>
              const Scaffold(body: Center(child: CircularProgressIndicator())),
        );
      },
      loading: () =>
          const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, st) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}
