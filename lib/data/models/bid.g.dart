// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bid _$BidFromJson(Map<String, dynamic> json) => Bid(
      id: json['id'] as String,
      requestId: json['requestId'] as String,
      bidderId: json['bidderId'] as String,
      price: (json['price'] as num).toDouble(),
      deliveredBy: DateTime.parse(json['deliveredBy'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      type: $enumDecode(_$RequestTypeEnumMap, json['type']),
      idemKey: json['idemKey'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$BidToJson(Bid instance) => <String, dynamic>{
      'id': instance.id,
      'requestId': instance.requestId,
      'bidderId': instance.bidderId,
      'price': instance.price,
      'deliveredBy': instance.deliveredBy.toIso8601String(),
      'createdAt': instance.createdAt.toIso8601String(),
      'type': _$RequestTypeEnumMap[instance.type]!,
      'idemKey': instance.idemKey,
      'note': instance.note,
    };

const _$RequestTypeEnumMap = {
  RequestType.materials: 'materials',
  RequestType.labwork: 'labwork',
};
