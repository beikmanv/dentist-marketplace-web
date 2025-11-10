import 'package:json_annotation/json_annotation.dart';

part 'lab_service.g.dart';

@JsonSerializable(explicitToJson: true)
class LabService {
  final String id;
  final String name;
  final double price;

  const LabService({required this.id, required this.name, required this.price});

  factory LabService.fromJson(Map<String, dynamic> json) =>
      _$LabServiceFromJson(json);

  Map<String, dynamic> toJson() => _$LabServiceToJson(this);
}
