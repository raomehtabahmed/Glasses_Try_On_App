import 'package:freezed_annotation/freezed_annotation.dart';

part 'prescription_model.freezed.dart';
part 'prescription_model.g.dart';

@freezed
class PrescriptionModel with _$PrescriptionModel {
  const factory PrescriptionModel({
    required String id,
    required String type,
    String? fileUrl,
    double? sphereRight,
    double? sphereLeft,
    double? cylinderRight,
    double? cylinderLeft,
    int? axisRight,
    int? axisLeft,
    double? pd,
    String? notes,
    DateTime? createdAt,
  }) = _PrescriptionModel;

  factory PrescriptionModel.fromJson(Map<String, dynamic> json) => _$PrescriptionModelFromJson(json);
}
