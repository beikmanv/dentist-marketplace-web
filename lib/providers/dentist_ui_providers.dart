import 'dart:typed_data';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'dentist_ui_providers.g.dart';

@riverpod
class HeroImage extends _$HeroImage {
  @override
  String? build() {
    return null;
  }

  void set({
    String? value,
  }) {
    state = value;
  }
}

@riverpod
class HeroImageBytes extends _$HeroImageBytes {
  @override
  Uint8List? build() {
    return null;
  }

  void set({
    Uint8List? value,
  }) {
    state = value;
  }
}