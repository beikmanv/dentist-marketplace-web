library i18n;

import 'package:easy_localization/easy_localization.dart';

/// Simple wrapper so you can keep using t('key')
String t(String key, {Map<String, String>? args}) =>
    tr(key, namedArgs: args);

/// Plural helper, e.g. tp('items', 3)
String tp(String key, num n, {Map<String, String>? args}) =>
    plural(key, n, namedArgs: args);
