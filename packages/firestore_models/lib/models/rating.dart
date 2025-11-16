import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'rating.freezed.dart';
part 'rating.g.dart';

@freezed
@firestoreOdm
abstract class Rating with _$Rating {
  const factory Rating({
    @DocumentIdField() required String id,
    required String requestId,
    required String recipientId,
    required String authorId,
    required int score,
    required DateTime createdAt,
    required DateTime updatedAt,
    required String idemKey,
    String? text,
  }) = _Rating;

  factory Rating.fromJson(Map<String, dynamic> json) => _$RatingFromJson(json);
}
