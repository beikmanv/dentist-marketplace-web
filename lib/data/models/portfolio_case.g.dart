// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'portfolio_case.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PortfolioCase _$PortfolioCaseFromJson(Map<String, dynamic> json) =>
    PortfolioCase(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$PortfolioCaseToJson(PortfolioCase instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'price': instance.price,
    };
