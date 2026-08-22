// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'prescription_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PrescriptionModel _$PrescriptionModelFromJson(Map<String, dynamic> json) {
  return _PrescriptionModel.fromJson(json);
}

/// @nodoc
mixin _$PrescriptionModel {
  String get id => throw _privateConstructorUsedError;
  String get type => throw _privateConstructorUsedError;
  String? get fileUrl => throw _privateConstructorUsedError;
  double? get sphereRight => throw _privateConstructorUsedError;
  double? get sphereLeft => throw _privateConstructorUsedError;
  double? get cylinderRight => throw _privateConstructorUsedError;
  double? get cylinderLeft => throw _privateConstructorUsedError;
  int? get axisRight => throw _privateConstructorUsedError;
  int? get axisLeft => throw _privateConstructorUsedError;
  double? get pd => throw _privateConstructorUsedError;
  String? get notes => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $PrescriptionModelCopyWith<PrescriptionModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrescriptionModelCopyWith<$Res> {
  factory $PrescriptionModelCopyWith(
          PrescriptionModel value, $Res Function(PrescriptionModel) then) =
      _$PrescriptionModelCopyWithImpl<$Res, PrescriptionModel>;
  @useResult
  $Res call(
      {String id,
      String type,
      String? fileUrl,
      double? sphereRight,
      double? sphereLeft,
      double? cylinderRight,
      double? cylinderLeft,
      int? axisRight,
      int? axisLeft,
      double? pd,
      String? notes,
      DateTime? createdAt});
}

/// @nodoc
class _$PrescriptionModelCopyWithImpl<$Res, $Val extends PrescriptionModel>
    implements $PrescriptionModelCopyWith<$Res> {
  _$PrescriptionModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? fileUrl = freezed,
    Object? sphereRight = freezed,
    Object? sphereLeft = freezed,
    Object? cylinderRight = freezed,
    Object? cylinderLeft = freezed,
    Object? axisRight = freezed,
    Object? axisLeft = freezed,
    Object? pd = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      fileUrl: freezed == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      sphereRight: freezed == sphereRight
          ? _value.sphereRight
          : sphereRight // ignore: cast_nullable_to_non_nullable
              as double?,
      sphereLeft: freezed == sphereLeft
          ? _value.sphereLeft
          : sphereLeft // ignore: cast_nullable_to_non_nullable
              as double?,
      cylinderRight: freezed == cylinderRight
          ? _value.cylinderRight
          : cylinderRight // ignore: cast_nullable_to_non_nullable
              as double?,
      cylinderLeft: freezed == cylinderLeft
          ? _value.cylinderLeft
          : cylinderLeft // ignore: cast_nullable_to_non_nullable
              as double?,
      axisRight: freezed == axisRight
          ? _value.axisRight
          : axisRight // ignore: cast_nullable_to_non_nullable
              as int?,
      axisLeft: freezed == axisLeft
          ? _value.axisLeft
          : axisLeft // ignore: cast_nullable_to_non_nullable
              as int?,
      pd: freezed == pd
          ? _value.pd
          : pd // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PrescriptionModelImplCopyWith<$Res>
    implements $PrescriptionModelCopyWith<$Res> {
  factory _$$PrescriptionModelImplCopyWith(_$PrescriptionModelImpl value,
          $Res Function(_$PrescriptionModelImpl) then) =
      __$$PrescriptionModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String type,
      String? fileUrl,
      double? sphereRight,
      double? sphereLeft,
      double? cylinderRight,
      double? cylinderLeft,
      int? axisRight,
      int? axisLeft,
      double? pd,
      String? notes,
      DateTime? createdAt});
}

/// @nodoc
class __$$PrescriptionModelImplCopyWithImpl<$Res>
    extends _$PrescriptionModelCopyWithImpl<$Res, _$PrescriptionModelImpl>
    implements _$$PrescriptionModelImplCopyWith<$Res> {
  __$$PrescriptionModelImplCopyWithImpl(_$PrescriptionModelImpl _value,
      $Res Function(_$PrescriptionModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? fileUrl = freezed,
    Object? sphereRight = freezed,
    Object? sphereLeft = freezed,
    Object? cylinderRight = freezed,
    Object? cylinderLeft = freezed,
    Object? axisRight = freezed,
    Object? axisLeft = freezed,
    Object? pd = freezed,
    Object? notes = freezed,
    Object? createdAt = freezed,
  }) {
    return _then(_$PrescriptionModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as String,
      fileUrl: freezed == fileUrl
          ? _value.fileUrl
          : fileUrl // ignore: cast_nullable_to_non_nullable
              as String?,
      sphereRight: freezed == sphereRight
          ? _value.sphereRight
          : sphereRight // ignore: cast_nullable_to_non_nullable
              as double?,
      sphereLeft: freezed == sphereLeft
          ? _value.sphereLeft
          : sphereLeft // ignore: cast_nullable_to_non_nullable
              as double?,
      cylinderRight: freezed == cylinderRight
          ? _value.cylinderRight
          : cylinderRight // ignore: cast_nullable_to_non_nullable
              as double?,
      cylinderLeft: freezed == cylinderLeft
          ? _value.cylinderLeft
          : cylinderLeft // ignore: cast_nullable_to_non_nullable
              as double?,
      axisRight: freezed == axisRight
          ? _value.axisRight
          : axisRight // ignore: cast_nullable_to_non_nullable
              as int?,
      axisLeft: freezed == axisLeft
          ? _value.axisLeft
          : axisLeft // ignore: cast_nullable_to_non_nullable
              as int?,
      pd: freezed == pd
          ? _value.pd
          : pd // ignore: cast_nullable_to_non_nullable
              as double?,
      notes: freezed == notes
          ? _value.notes
          : notes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PrescriptionModelImpl implements _PrescriptionModel {
  const _$PrescriptionModelImpl(
      {required this.id,
      required this.type,
      this.fileUrl,
      this.sphereRight,
      this.sphereLeft,
      this.cylinderRight,
      this.cylinderLeft,
      this.axisRight,
      this.axisLeft,
      this.pd,
      this.notes,
      this.createdAt});

  factory _$PrescriptionModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrescriptionModelImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  @override
  final String? fileUrl;
  @override
  final double? sphereRight;
  @override
  final double? sphereLeft;
  @override
  final double? cylinderRight;
  @override
  final double? cylinderLeft;
  @override
  final int? axisRight;
  @override
  final int? axisLeft;
  @override
  final double? pd;
  @override
  final String? notes;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'PrescriptionModel(id: $id, type: $type, fileUrl: $fileUrl, sphereRight: $sphereRight, sphereLeft: $sphereLeft, cylinderRight: $cylinderRight, cylinderLeft: $cylinderLeft, axisRight: $axisRight, axisLeft: $axisLeft, pd: $pd, notes: $notes, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrescriptionModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.fileUrl, fileUrl) || other.fileUrl == fileUrl) &&
            (identical(other.sphereRight, sphereRight) ||
                other.sphereRight == sphereRight) &&
            (identical(other.sphereLeft, sphereLeft) ||
                other.sphereLeft == sphereLeft) &&
            (identical(other.cylinderRight, cylinderRight) ||
                other.cylinderRight == cylinderRight) &&
            (identical(other.cylinderLeft, cylinderLeft) ||
                other.cylinderLeft == cylinderLeft) &&
            (identical(other.axisRight, axisRight) ||
                other.axisRight == axisRight) &&
            (identical(other.axisLeft, axisLeft) ||
                other.axisLeft == axisLeft) &&
            (identical(other.pd, pd) || other.pd == pd) &&
            (identical(other.notes, notes) || other.notes == notes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      type,
      fileUrl,
      sphereRight,
      sphereLeft,
      cylinderRight,
      cylinderLeft,
      axisRight,
      axisLeft,
      pd,
      notes,
      createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$PrescriptionModelImplCopyWith<_$PrescriptionModelImpl> get copyWith =>
      __$$PrescriptionModelImplCopyWithImpl<_$PrescriptionModelImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PrescriptionModelImplToJson(
      this,
    );
  }
}

abstract class _PrescriptionModel implements PrescriptionModel {
  const factory _PrescriptionModel(
      {required final String id,
      required final String type,
      final String? fileUrl,
      final double? sphereRight,
      final double? sphereLeft,
      final double? cylinderRight,
      final double? cylinderLeft,
      final int? axisRight,
      final int? axisLeft,
      final double? pd,
      final String? notes,
      final DateTime? createdAt}) = _$PrescriptionModelImpl;

  factory _PrescriptionModel.fromJson(Map<String, dynamic> json) =
      _$PrescriptionModelImpl.fromJson;

  @override
  String get id;
  @override
  String get type;
  @override
  String? get fileUrl;
  @override
  double? get sphereRight;
  @override
  double? get sphereLeft;
  @override
  double? get cylinderRight;
  @override
  double? get cylinderLeft;
  @override
  int? get axisRight;
  @override
  int? get axisLeft;
  @override
  double? get pd;
  @override
  String? get notes;
  @override
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$PrescriptionModelImplCopyWith<_$PrescriptionModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
