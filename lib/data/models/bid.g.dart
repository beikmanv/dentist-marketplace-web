// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bid _$BidFromJson(Map<String, dynamic> json) => Bid(
      id: json['id'] as String,
      request: RequestItem.fromJson(json['request'] as Map<String, dynamic>),
      bidder: AppUser.fromJson(json['bidder'] as Map<String, dynamic>),
      price: (json['price'] as num).toDouble(),
      deliveredBy: DateTime.parse(json['deliveredBy'] as String),
      createdAt: DateTime.parse(json['createdAt'] as String),
      type: $enumDecode(_$RequestTypeEnumMap, json['type']),
      idemKey: json['idemKey'] as String,
      note: json['note'] as String?,
    );

Map<String, dynamic> _$BidToJson(Bid instance) => <String, dynamic>{
      'id': instance.id,
      'request': instance.request.toJson(),
      'bidder': instance.bidder.toJson(),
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
