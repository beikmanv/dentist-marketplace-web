import 'package:flutter/material.dart';

class CartRow extends StatelessWidget {
  final String title;
  final Widget? subtitle;
  final int quantity;
  final VoidCallback? onMinus;
  final VoidCallback? onPlus;

  const CartRow({
    super.key,
    required this.title,
    this.subtitle,
    required this.quantity,
    required this.onMinus,
    required this.onPlus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: subtitle,
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: onMinus,
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$quantity', style: Theme.of(context).textTheme.titleMedium),
            IconButton(
              onPressed: onPlus,
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
      ),
    );
  }
}
