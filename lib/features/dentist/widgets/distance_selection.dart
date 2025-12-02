import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class DistanceSelection extends StatelessWidget {
  final double maxDistanceKm;
  final void Function(double) onSelect;

  const DistanceSelection({
    super.key,
    required this.maxDistanceKm,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'materials.confirm.distanceTitle'.tr(),
            style: Theme.of(context).textTheme.labelLarge,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              ChoiceChip(
                label: Text('materials.distance.20km'.tr()),
                selected: maxDistanceKm == 20,
                onSelected: (_) => onSelect(20),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text('materials.distance.city'.tr()),
                selected: maxDistanceKm == 50,
                onSelected: (_) => onSelect(50),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text('materials.distance.nation'.tr()),
                selected: maxDistanceKm == 9999,
                onSelected: (_) => onSelect(9999),
              ),
              const Spacer(),
              Text(
                '${maxDistanceKm.toInt()} km',
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
          Slider(
            min: 5,
            max: 200,
            value: maxDistanceKm.clamp(5, 200).toDouble(),
            onChanged: (v) => onSelect(v),
          ),
        ],
      ),
    );
  }
}
