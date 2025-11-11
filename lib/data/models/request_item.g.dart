// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestItem _$RequestItemFromJson(Map<String, dynamic> json) => RequestItem(
      id: json['id'] as String,
      type: $enumDecode(_$RequestTypeEnumMap, json['type']),
      dentist: AppUser.fromJson(json['dentist'] as Map<String, dynamic>),
      acceptedLab: json['acceptedLab'] == null
          ? null
          : AppUser.fromJson(json['acceptedLab'] as Map<String, dynamic>),
      acceptedSupplier: json['acceptedSupplier'] == null
          ? null
          : AppUser.fromJson(json['acceptedSupplier'] as Map<String, dynamic>),
      status: $enumDecode(_$RequestStatusEnumMap, json['status']),
      items: (json['items'] as List<dynamic>)
          .map((e) => MaterialItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      maxDistanceKm: (json['maxDistanceKm'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      target: json['target'] == null
          ? null
          : AppUser.fromJson(json['target'] as Map<String, dynamic>),
      destination: json['destination'] == null
          ? null
          : LatLng.fromJson(json['destination'] as Map<String, dynamic>),
      note: json['note'] as String?,
      requiredBy: json['requiredBy'] == null
          ? null
          : DateTime.parse(json['requiredBy'] as String),
      idemKey: json['idemKey'] as String?,
      labStage: $enumDecodeNullable(_$LabCaseStageEnumMap, json['labStage']),
    );

Map<String, dynamic> _$RequestItemToJson(RequestItem instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': _$RequestTypeEnumMap[instance.type]!,
      'dentist': instance.dentist.toJson(),
      'acceptedLab': instance.acceptedLab?.toJson(),
      'acceptedSupplier': instance.acceptedSupplier?.toJson(),
      'status': _$RequestStatusEnumMap[instance.status]!,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'maxDistanceKm': instance.maxDistanceKm,
      'createdAt': instance.createdAt.toIso8601String(),
      'target': instance.target?.toJson(),
      'destination': instance.destination?.toJson(),
      'note': instance.note,
      'requiredBy': instance.requiredBy?.toIso8601String(),
      'idemKey': instance.idemKey,
      'labStage': _$LabCaseStageEnumMap[instance.labStage],
    };

const _$RequestTypeEnumMap = {
  RequestType.materials: 'materials',
  RequestType.labwork: 'labwork',
};

const _$RequestStatusEnumMap = {
  RequestStatus.requested: 'requested',
  RequestStatus.accepted: 'accepted',
  RequestStatus.inProgress: 'inProgress',
  RequestStatus.ready: 'ready',
  RequestStatus.delivered: 'delivered',
  RequestStatus.completed: 'completed',
  RequestStatus.cancelled: 'cancelled',
};

const _$LabCaseStageEnumMap = {
  LabCaseStage.pickup: 'pickup',
  LabCaseStage.inDesign: 'inDesign',
  LabCaseStage.ready: 'ready',
  LabCaseStage.delivered: 'delivered',
};
