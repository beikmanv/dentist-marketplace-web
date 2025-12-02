import 'dart:convert';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

extension MapValueTranslation on Map<String, String> {
  String tr(BuildContext context, {String fallback = 'en'}) {
    final lang = context.locale.languageCode;
    return this[lang] ?? this[fallback] ?? '';
  }
}

extension PrettierMap on Object {
  String prettify() {
    const JsonEncoder encoder = JsonEncoder.withIndent('  ');
    final jsonString = encoder.convert(this);
    return jsonString;
  }
}
