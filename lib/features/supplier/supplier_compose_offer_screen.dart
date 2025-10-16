import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers.dart';

class SupplierComposeOfferScreen extends ConsumerStatefulWidget {
  final String rfqId;
  const SupplierComposeOfferScreen({super.key, required this.rfqId});

  @override
  ConsumerState<SupplierComposeOfferScreen> createState() => _SupplierComposeOfferScreenState();
}

class _SupplierComposeOfferScreenState extends ConsumerState<SupplierComposeOfferScreen> {
  final _priceCtrl = TextEditingController();
  final _etaCtrl = TextEditingController(text: '2h');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Make an Offer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          TextField(controller: _priceCtrl, decoration: const InputDecoration(labelText: 'Price'), keyboardType: TextInputType.number),
          const SizedBox(height: 8),
          TextField(controller: _etaCtrl, decoration: const InputDecoration(labelText: 'ETA (e.g., 2h)')),
          const Spacer(),
          ElevatedButton(
            onPressed: () {
              final price = double.tryParse(_priceCtrl.text.trim());
              final eta = _etaCtrl.text.trim();
              if (price == null || eta.isEmpty) return;
              final me = ref.read(currentUserProvider);
              if (me == null) return;
              ref.read(repoProvider).addBid(
                requestId: widget.rfqId,
                supplierId: me.id,
                price: price,
                eta: eta,
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Offer sent')));
            },
            child: const Text('Submit Offer'),
          ),
        ]),
      ),
    );
  }
}
