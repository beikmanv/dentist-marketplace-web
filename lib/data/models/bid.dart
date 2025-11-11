import 'package:dental_marketplace_mvp/data/enums.dart';
import 'package:dental_marketplace_mvp/data/models/app_user.dart';
import 'package:dental_marketplace_mvp/data/models/request_item.dart';
import 'package:json_annotation/json_annotation.dart';
part 'bid.g.dart';

@JsonSerializable(explicitToJson: true)
class Bid {
  final String id;
  final RequestItem request;
  final AppUser bidder;
  final double price;
  final DateTime deliveredBy;
  final DateTime createdAt;
  final RequestType type;
  final String idemKey;
  final String? note;

  const Bid({
    required this.id,
    required this.request,
    required this.bidder,
    required this.price,
    required this.deliveredBy,
    required this.createdAt,
    required this.type,
    required this.idemKey,
    this.note,
  });

  factory Bid.fromJson(Map<String, dynamic> json) => _$BidFromJson(json);

  Map<String, dynamic> toJson() => _$BidToJson(this);
}
