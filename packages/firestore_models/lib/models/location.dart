import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'location.freezed.dart';
part 'location.g.dart';

@freezed
@firestoreOdm
@JsonSerializable(explicitToJson: true)
class Location with _$Location {
  const Location({
    required this.lat,
    required this.lng,
  });

  @override
  final double lat;
  @override
  final double lng;

  factory Location.fromLatLng(LatLng value) =>
      Location(lat: value.latitude, lng: value.longitude);

  LatLng toLatLng() => LatLng(lat, lng);

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);

  Map<String, Object?> toJson() => _$LocationToJson(this);
}

Map<String, Object?>? locationToJson(Location? loc) => loc?.toJson();

Location locationFromJson(Map<String, dynamic> json) =>
    Location.fromJson(json);