// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'prescription_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PrescriptionModelImpl _$$PrescriptionModelImplFromJson(
        Map<String, dynamic> json) =>
    _$PrescriptionModelImpl(
      id: json['id'] as String,
      type: json['type'] as String,
      fileUrl: json['fileUrl'] as String?,
      sphereRight: (json['sphereRight'] as num?)?.toDouble(),
      sphereLeft: (json['sphereLeft'] as num?)?.toDouble(),
      cylinderRight: (json['cylinderRight'] as num?)?.toDouble(),
      cylinderLeft: (json['cylinderLeft'] as num?)?.toDouble(),
      axisRight: (json['axisRight'] as num?)?.toInt(),
      axisLeft: (json['axisLeft'] as num?)?.toInt(),
      pd: (json['pd'] as num?)?.toDouble(),
      notes: json['notes'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$PrescriptionModelImplToJson(
        _$PrescriptionModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'fileUrl': instance.fileUrl,
      'sphereRight': instance.sphereRight,
      'sphereLeft': instance.sphereLeft,
      'cylinderRight': instance.cylinderRight,
      'cylinderLeft': instance.cylinderLeft,
      'axisRight': instance.axisRight,
      'axisLeft': instance.axisLeft,
      'pd': instance.pd,
      'notes': instance.notes,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
