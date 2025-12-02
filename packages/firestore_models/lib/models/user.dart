import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/profile.dart';
import 'package:firebase_auth/firebase_auth.dart' as auth;
import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user.freezed.dart';
part 'user.g.dart';

@freezed
@firestoreOdm
abstract class User with _$User {
  const factory User({
    @DocumentIdField() required String id,
    required String name,
    required String email,
    required UserRole role,
    @JsonKey(toJson: _profileToJson, fromJson: _profileFromJson)
    required Profile profile,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? lastLogin,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
}

Map<String, dynamic> _profileToJson(Profile profile) => profile.toJson();

Profile _profileFromJson(Map<String, dynamic> json) =>
    Profile.fromJson(json);

// Wrapper to prevent Riverpod codegen conflict
class FirebaseUser {
  final auth.User raw;

  FirebaseUser(this.raw);
}
