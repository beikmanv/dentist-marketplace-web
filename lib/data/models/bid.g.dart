// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bid.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Bid _$BidFromJson(Map<String, dynamic> json) => Bid(
      id: json['id'] as String,
      requestId: json['requestId'] as String,
      supplierId: json['supplierId'] as String,
      price: (json['price'] as num).toDouble(),
      eta: json['eta'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$BidToJson(Bid instance) => <String, dynamic>{
      'id': instance.id,
      'requestId': instance.requestId,
      'supplierId': instance.supplierId,
      'price': instance.price,
      'eta': instance.eta,
      'createdAt': instance.createdAt.toIso8601String(),
    };
