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
    @Default("usd") String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
    required DateTime dueAt,
    required String idemKey,
    @Default(BidStatus.pending) required BidStatus status,
    String? note,
  }) = _Bid;

  factory Bid.fromJson(Map<String, dynamic> json) => _$BidFromJson(json);
}