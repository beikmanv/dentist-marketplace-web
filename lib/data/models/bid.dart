import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:json_annotation/json_annotation.dart';
part 'bid.g.dart';

@JsonSerializable(explicitToJson: true)

class Bid {
  final String id;
  final String requestId;
  final String bidderId;
  final double price;
  final DateTime deliveredBy;
  final DateTime createdAt;
  final RequestType type;
  final String idemKey;
  final String? note;

  const Bid({
    required this.id,
    required this.requestId,
    required this.bidderId,
    required this.price,
    required this.deliveredBy,
    required this.createdAt,
    required this.type,
    required this.idemKey,
    this.note,
  });

  factory Bid.fromJson(Map<String, dynamic> json) =>
      _$BidFromJson(json);

  Map<String, dynamic> toJson() => _$BidToJson(this);
}
