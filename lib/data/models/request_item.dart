import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:latlong2/latlong.dart';

import 'material_item.dart';

part 'request_item.g.dart';

@JsonSerializable(explicitToJson: true)
class RequestItem {
  final String id;
  final RequestType type;
  final String dentistId;
  final String? acceptedLabId;
  final String? acceptedSupplierId; // supplier OR laboratory
  final RequestStatus status;
  final List<MaterialItem> items;
  final double maxDistanceKm;
  final DateTime createdAt;
  final String? targetId; // for labwork (chosen laboratory)
  final LatLng? destination; // optional: used for map/location
  final String? note; // optional: dentist's note / case notes
  final DateTime? requiredBy;
  final String? idemKey;
  final LabCaseStage? labStage;

  const RequestItem({
    required this.id,
    required this.type,
    required this.dentistId,
    this.acceptedLabId,
    this.acceptedSupplierId,
    required this.status,
    required this.items,
    required this.maxDistanceKm,
    required this.createdAt,
    this.targetId,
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
    String? acceptedLabId,
    String? acceptedSupplierId,
    RequestStatus? status,
    String? note,
  }) {
    return RequestItem(
      id: id,
      type: type,
      dentistId: dentistId,
      acceptedLabId: acceptedLabId ?? this.acceptedLabId,
      acceptedSupplierId: acceptedSupplierId ?? this.acceptedSupplierId,
      status: status ?? this.status,
      items: items,
      maxDistanceKm: maxDistanceKm,
      createdAt: createdAt,
      targetId: targetId,
      destination: destination,
      note: note ?? this.note,
      requiredBy: requiredBy,
      idemKey: idemKey,
      labStage: labStage,
    );
  }
}
