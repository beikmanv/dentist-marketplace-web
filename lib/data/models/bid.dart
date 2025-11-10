import 'package:json_annotation/json_annotation.dart';
part 'bid.g.dart';

@JsonSerializable(explicitToJson: true)

class Bid {
  final String id;
  final String requestId;
  final String supplierId;
  final double price;
  final String eta; // example: "24h", "Same day"
  final DateTime createdAt;

  const Bid({
    required this.id,
    required this.requestId,
    required this.supplierId,
    required this.price,
    required this.eta,
    required this.createdAt,
  });

  factory Bid.fromJson(Map<String, dynamic> json) =>
      _$BidFromJson(json);

  Map<String, dynamic> toJson() => _$BidToJson(this);
}
