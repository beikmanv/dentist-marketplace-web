// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lab_service.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LabService _$LabServiceFromJson(Map<String, dynamic> json) => LabService(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$LabServiceToJson(LabService instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
    };
