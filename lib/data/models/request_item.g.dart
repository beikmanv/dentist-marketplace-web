// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'request_item.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RequestItem _$RequestItemFromJson(Map<String, dynamic> json) => RequestItem(
      id: json['id'] as String,
      type: $enumDecode(_$RequestTypeEnumMap, json['type']),
      dentistId: json['dentistId'] as String,
      acceptedLabId: json['acceptedLabId'] as String?,
      acceptedSupplierId: json['acceptedSupplierId'] as String?,
      status: $enumDecode(_$RequestStatusEnumMap, json['status']),
      items: (json['items'] as List<dynamic>)
          .map((e) => MaterialItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      maxDistanceKm: (json['maxDistanceKm'] as num).toDouble(),
      createdAt: DateTime.parse(json['createdAt'] as String),
      targetId: json['targetId'] as String?,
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
      'dentistId': instance.dentistId,
      'acceptedLabId': instance.acceptedLabId,
      'acceptedSupplierId': instance.acceptedSupplierId,
      'status': _$RequestStatusEnumMap[instance.status]!,
      'items': instance.items.map((e) => e.toJson()).toList(),
      'maxDistanceKm': instance.maxDistanceKm,
      'createdAt': instance.createdAt.toIso8601String(),
      'targetId': instance.targetId,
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
