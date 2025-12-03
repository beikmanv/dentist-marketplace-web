import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

extension LocalizedFormatting on DateTime {
  String toLocalFull(BuildContext context) {
    DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
      Localizations.localeOf(context).toString(),
    ).add_Hm();
    return dateTimeFormat.format(toLocal());
  }

  String toLocalFullDate(BuildContext context) {
    DateFormat dateTimeFormat = DateFormat.yMMMMEEEEd(
      Localizations.localeOf(context).toString(),
    );
    return dateTimeFormat.format(toLocal());
  }

  String toLocalTimeOnly(BuildContext context) {
    DateFormat dateTimeFormat = DateFormat.Hm(
      Localizations.localeOf(context).toString(),
    );
    return dateTimeFormat.format(toLocal());
  }
}
