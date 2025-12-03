import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class RequestDetailBottomSheet extends StatelessWidget {
  final TextEditingController priceCtrl;
  final TextEditingController etaCtrl;
  final TextEditingController noteCtrl;

  const RequestDetailBottomSheet({super.key, required this.priceCtrl, required this.etaCtrl, required this.noteCtrl});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'action.offerPrice'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: priceCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: 'bid.price'.tr()),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: etaCtrl,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'bid.eta'.tr()),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: noteCtrl,
            decoration: const InputDecoration(labelText: 'Note (optional)'),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () => Navigator.pop(context, false),
                child: Text('common.cancel'.tr()),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: () => Navigator.pop(context, true),
                child: Text('common.submit'.tr()),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
