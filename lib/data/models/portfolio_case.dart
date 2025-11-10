import 'package:json_annotation/json_annotation.dart';

part 'portfolio_case.g.dart';

@JsonSerializable(explicitToJson: true)
class PortfolioCase {
  final String id;
  final String name;
  final double price;

  const PortfolioCase({required this.id, required this.name, required this.price});

  factory PortfolioCase.fromJson(Map<String, dynamic> json) =>
      _$PortfolioCaseFromJson(json);

  Map<String, dynamic> toJson() => _$PortfolioCaseToJson(this);
}
