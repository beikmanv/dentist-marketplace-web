import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'location.freezed.dart';
part 'location.g.dart';

@freezed
@firestoreOdm
abstract class Location with _$Location {
  const factory Location({
    required double lat,
    required double lng,
  }) = _Location;

  factory Location.fromLatLng(LatLng value) =>
      Location(lat: value.latitude, lng: value.longitude);

  LatLng toLatLng() => LatLng(lat, lng);

  factory Location.fromJson(Map<String, dynamic> json) =>
      _$LocationFromJson(json);
}
