import 'package:dental_marketplace_models/models/location.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:firestore_odm/firestore_odm.dart';

part 'profile.freezed.dart';
part 'profile.g.dart';

const Location istanbul = Location(lat: 41.0082, lng: 28.978);

@freezed
@firestoreOdm
abstract class Profile with _$Profile {
  const factory Profile({
    @Default('') String name,
    @Default('') String about,
    @JsonKey(toJson: locationToJson, fromJson: locationFromJson)
    @Default(Location(lat: 41.0082, lng: 28.978))
    Location location,
    @Default(0.0) double averageRating,
  }) = _Profile;

  factory Profile.fromJson(Map<String, dynamic> json) =>
      _$ProfileFromJson(json);
}