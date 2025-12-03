import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

extension PriceParser on int {
  String toPrice(BuildContext context, String currency) {
    return NumberFormat.simpleCurrency(
      name: currency.toUpperCase(),
      locale: context.locale.languageCode,
    ).format(this / 100);
  }
}
