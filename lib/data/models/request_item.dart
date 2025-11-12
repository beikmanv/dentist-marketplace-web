import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:latlong2/latlong.dart';

import 'material_item.dart';

part 'request_item.g.dart';

@JsonSerializable(explicitToJson: true)
class RequestItem {
  final String id;
  final RequestType type;
  final AppUser dentist;
  final AppUser? acceptedLab;
  final AppUser? acceptedSupplier; // supplier OR laboratory
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm;
  final DateTime createdAt;
  final AppUser? target; // for labwork (chosen laboratory)
  final LatLng? destination; // optional: used for map/location
  final String? note; // optional: dentist's note / case notes
  final DateTime? requiredBy;
  final String? idemKey;
  final LabCaseStage? labStage;

  const RequestItem({
    required this.id,
    required this.type,
    required this.dentist,
    this.acceptedLab,
    this.acceptedSupplier,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
    this.target,
    this.destination,
    this.note,
    this.requiredBy,
    this.idemKey,
    this.labStage,
  });

  factory RequestItem.fromJson(Map<String, dynamic> json) =>
      _$RequestItemFromJson(json);

  Map<String, dynamic> toJson() => _$RequestItemToJson(this);

  RequestItem copyWith({
    AppUser? acceptedLab,
    AppUser? acceptedSupplier,
    RequestStatus? status,
    String? note,
  }) {
    return RequestItem(
      id: id,
      type: type,
      dentist: dentist,
      acceptedLab: acceptedLab ?? this.acceptedLab,
      acceptedSupplier: acceptedSupplier ?? this.acceptedSupplier,
      status: status ?? this.status,
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: createdAt,
      target: target,
      destination: destination,
      note: note ?? this.note,
      requiredBy: requiredBy,
      idemKey: idemKey,
      labStage: labStage,
    );
  }
}
