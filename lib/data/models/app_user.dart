import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'app_user.g.dart';

const LatLng istanbul = LatLng(41.0082, 28.978);

@JsonSerializable(explicitToJson: true)
class AppUser {
  final String id;
  @JsonKey(defaultValue: 'Anonymous User')
  final String name;
  @JsonKey(defaultValue: '')
  final String email;
  @JsonKey(defaultValue: Role.dentist)
  final Role role;
  @JsonKey(fromJson: locationFromJson)
  final LatLng location;
  final double? rating;
  final String? about;

  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    required this.location,
    this.rating,
    this.about,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);

  static LatLng locationFromJson(Map<String, dynamic>? json) {
    // Provide default if JSON is null
    if (json == null) return istanbul;

    return LatLng.fromJson(json);
  }

  Map<String, dynamic> toJson() => _$AppUserToJson(this);

  AppUser copyWith({
    String? name,
    String? email,
    Role? role,
    LatLng? location,
    double? rating,
    String? about,
  }) {
    return AppUser(
      id: id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      location: location ?? this.location,
      rating: rating ?? this.rating,
      about: about ?? this.about,
    );
  }
}
