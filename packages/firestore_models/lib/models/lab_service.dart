import 'package:firestore_odm/firestore_odm.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'lab_service.freezed.dart';
part 'lab_service.g.dart';

@freezed
@firestoreOdm
abstract class LabService with _$LabService {
  const factory LabService({
    @DocumentIdField() required String id,
    required String name,
    required int subunitPrice,
    required String currency,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _LabService;

  factory LabService.fromJson(Map<String, dynamic> json) => _$LabServiceFromJson(json);
}
