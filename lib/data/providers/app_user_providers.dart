import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/repositories/app_user_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

final appUserById = StreamProvider.family<AppUser?, String>((ref, id) {
  final repo = AppUserRepository(FirebaseFirestore.instance);
  return repo.streamUserById(id);
});