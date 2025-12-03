import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/location.dart';
import 'package:dental_marketplace_models/models/material.dart';
import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'request.freezed.dart';
part 'request.g.dart';

abstract class BaseRequest {
  String get id;
  String get senderId;
  DateTime get createdAt;
  DateTime get updatedAt;
  Duration get deadline;
  String get idemKey;
  Enum get status;

  RequestKind get kind;
  DateTime get requestedAt;
  DateTime get requiredAt;
}

@freezed
@firestoreOdm
abstract class LabworkRequest with _$LabworkRequest implements BaseRequest {
  const LabworkRequest._();

  const factory LabworkRequest({
    @DocumentIdField() required String id,
    required String senderId,
    required String recipientId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required Duration deadline,
    required LabworkStatus status,
    required String idemKey,
    String? note,
  }) = _LabworkRequest;

  factory LabworkRequest.fromJson(Map<String, dynamic> json) =>
      _$LabworkRequestFromJson(json);

  @override
  RequestKind get kind => RequestKind.labwork;

  @override
  DateTime get requestedAt {
    return createdAt;
  }

  @override
  DateTime get requiredAt {
    return createdAt.add(deadline);
  }
}

@freezed
@firestoreOdm
abstract class MaterialsRequest with _$MaterialsRequest implements BaseRequest {
  const MaterialsRequest._();

  const factory MaterialsRequest({
    @DocumentIdField() required String id,
    required String senderId,
    required DateTime createdAt,
    required DateTime updatedAt,
    required Duration deadline,
    required MaterialsStatus status,
    required String idemKey,
    @Default([]) List<MaterialOrder>? materials,
    @Default(20.0) double catchmentAreaKm,
    @JsonKey(toJson: locationToJson, fromJson: locationFromJson)
    Location? destination,
    String? recipientId,
    String? note,
  }) = _MaterialsRequest;

  factory MaterialsRequest.fromJson(Map<String, dynamic> json) =>
      _$MaterialsRequestFromJson(json);

  @override
  RequestKind get kind => RequestKind.materials;

  @override
  DateTime get requestedAt {
    return createdAt;
  }

  @override
  DateTime get requiredAt {
    return createdAt.add(deadline);
  }
}
