import 'package:dental_marketplace_models/models/enums.dart';
import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'bid.freezed.dart';
part 'bid.g.dart';

@freezed
@firestoreOdm
abstract class Bid with _$Bid {
  const factory Bid({
    @DocumentIdField() required String id,
    required String requestId,
    required String senderId,
    required int subunitPrice,
    required String currency,
    required Duration deadline,
    required String idemKey,
    required BidStatus status,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? note,
  }) = _Bid;

  factory Bid.fromJson(Map<String, dynamic> json) => _$BidFromJson(json);
}
