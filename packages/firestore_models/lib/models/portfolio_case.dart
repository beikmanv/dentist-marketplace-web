import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'portfolio_case.freezed.dart';
part 'portfolio_case.g.dart';

@freezed
@firestoreOdm
abstract class PortfolioCase with _$PortfolioCase {
  const factory PortfolioCase({
    @DocumentIdField() required String id,
    required String name,
    required int subunitPrice,
    @Default("usd") String currency,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _PortfolioCase;

  factory PortfolioCase.fromJson(Map<String, dynamic> json) => _$PortfolioCaseFromJson(json);
}
