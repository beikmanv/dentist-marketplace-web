import 'package:dental_marketplace_models/models/enums.dart';
import 'package:dental_marketplace_models/models/location.dart';
import 'package:dental_marketplace_models/models/material.dart';
import 'package:fast_immutable_collections/fast_immutable_collections.dart';
import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'request.freezed.dart';
part 'request.g.dart';

abstract class BaseRequest {
  String get id;
  String get senderId;
  DateTime get createdAt;
  DateTime get updatedAt;
  DateTime get requiredAt;
  String get idemKey;
  Enum get status;

  RequestKind get kind;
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
    required DateTime requiredAt,
    required LabworkStatus status,
    required String idemKey,
    String? note,
  }) = _LabworkRequest;

  factory LabworkRequest.fromJson(Map<String, dynamic> json) =>
      _$LabworkRequestFromJson(json);

  @override
  RequestKind get kind => RequestKind.labwork;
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
    required DateTime requiredAt,
    required IList<Material> materials,
    required MaterialsStatus status,
    required String idemKey,
    @Default(20.0) double catchmentAreaKm,
    Location? destination,
    String? recipientId,
    String? note,
  }) = _MaterialsRequest;

  factory MaterialsRequest.fromJson(Map<String, dynamic> json) =>
      _$MaterialsRequestFromJson(json);

  @override
  RequestKind get kind => RequestKind.materials;
}
