import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class NewRequestSheet extends StatelessWidget {
  const NewRequestSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      icon: const Icon(Icons.add),
      label: Text('requestsInbox.newRequest'.tr()),
      onPressed: () {
        showModalBottomSheet(
          context: context,
          showDragHandle: true,
          builder: (_) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  leading: const Icon(Icons.shopping_bag_outlined),
                  title: Text('requestsInbox.materialOrder'.tr()),
                  subtitle: Text('requestsInbox.materialOrderSubtitle'.tr()),
                  onTap: () {
                    Navigator.pop(context);
                    context.push('/materials/new');
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.biotech_outlined),
                  title: Text('requestsInbox.requestLaboratory'.tr()),
                  subtitle: Text(
                    'requestsInbox.requestLaboratorySubtitle'.tr(),
                  ),
                  onTap: () {
                    Navigator.pop(context);
                    context.push('/labs');
                  },
                ),
                const SizedBox(height: 6),
              ],
            ),
          ),
        );
      },
    );
  }
}
