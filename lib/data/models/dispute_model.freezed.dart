// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dispute_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

DisputeModel _$DisputeModelFromJson(Map<String, dynamic> json) {
  return _DisputeModel.fromJson(json);
}

/// @nodoc
mixin _$DisputeModel {
  String get id => throw _privateConstructorUsedError;
  String get orderId => throw _privateConstructorUsedError;
  String get customerId => throw _privateConstructorUsedError;
  String get customerName => throw _privateConstructorUsedError;
  String get reason => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  List<String> get attachments => throw _privateConstructorUsedError;
  String get status => throw _privateConstructorUsedError;
  List<DisputeMessage> get messages => throw _privateConstructorUsedError;
  String? get resolutionNotes => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;
  DateTime? get resolvedAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DisputeModelCopyWith<DisputeModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DisputeModelCopyWith<$Res> {
  factory $DisputeModelCopyWith(
          DisputeModel value, $Res Function(DisputeModel) then) =
      _$DisputeModelCopyWithImpl<$Res, DisputeModel>;
  @useResult
  $Res call(
      {String id,
      String orderId,
      String customerId,
      String customerName,
      String reason,
      String description,
      List<String> attachments,
      String status,
      List<DisputeMessage> messages,
      String? resolutionNotes,
      DateTime? createdAt,
      DateTime? resolvedAt});
}

/// @nodoc
class _$DisputeModelCopyWithImpl<$Res, $Val extends DisputeModel>
    implements $DisputeModelCopyWith<$Res> {
  _$DisputeModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? reason = null,
    Object? description = null,
    Object? attachments = null,
    Object? status = null,
    Object? messages = null,
    Object? resolutionNotes = freezed,
    Object? createdAt = freezed,
    Object? resolvedAt = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      attachments: null == attachments
          ? _value.attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      messages: null == messages
          ? _value.messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<DisputeMessage>,
      resolutionNotes: freezed == resolutionNotes
          ? _value.resolutionNotes
          : resolutionNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DisputeModelImplCopyWith<$Res>
    implements $DisputeModelCopyWith<$Res> {
  factory _$$DisputeModelImplCopyWith(
          _$DisputeModelImpl value, $Res Function(_$DisputeModelImpl) then) =
      __$$DisputeModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String id,
      String orderId,
      String customerId,
      String customerName,
      String reason,
      String description,
      List<String> attachments,
      String status,
      List<DisputeMessage> messages,
      String? resolutionNotes,
      DateTime? createdAt,
      DateTime? resolvedAt});
}

/// @nodoc
class __$$DisputeModelImplCopyWithImpl<$Res>
    extends _$DisputeModelCopyWithImpl<$Res, _$DisputeModelImpl>
    implements _$$DisputeModelImplCopyWith<$Res> {
  __$$DisputeModelImplCopyWithImpl(
      _$DisputeModelImpl _value, $Res Function(_$DisputeModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? orderId = null,
    Object? customerId = null,
    Object? customerName = null,
    Object? reason = null,
    Object? description = null,
    Object? attachments = null,
    Object? status = null,
    Object? messages = null,
    Object? resolutionNotes = freezed,
    Object? createdAt = freezed,
    Object? resolvedAt = freezed,
  }) {
    return _then(_$DisputeModelImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as String,
      orderId: null == orderId
          ? _value.orderId
          : orderId // ignore: cast_nullable_to_non_nullable
              as String,
      customerId: null == customerId
          ? _value.customerId
          : customerId // ignore: cast_nullable_to_non_nullable
              as String,
      customerName: null == customerName
          ? _value.customerName
          : customerName // ignore: cast_nullable_to_non_nullable
              as String,
      reason: null == reason
          ? _value.reason
          : reason // ignore: cast_nullable_to_non_nullable
              as String,
      description: null == description
          ? _value.description
          : description // ignore: cast_nullable_to_non_nullable
              as String,
      attachments: null == attachments
          ? _value._attachments
          : attachments // ignore: cast_nullable_to_non_nullable
              as List<String>,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String,
      messages: null == messages
          ? _value._messages
          : messages // ignore: cast_nullable_to_non_nullable
              as List<DisputeMessage>,
      resolutionNotes: freezed == resolutionNotes
          ? _value.resolutionNotes
          : resolutionNotes // ignore: cast_nullable_to_non_nullable
              as String?,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
      resolvedAt: freezed == resolvedAt
          ? _value.resolvedAt
          : resolvedAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DisputeModelImpl implements _DisputeModel {
  const _$DisputeModelImpl(
      {required this.id,
      required this.orderId,
      required this.customerId,
      required this.customerName,
      required this.reason,
      required this.description,
      final List<String> attachments = const <String>[],
      required this.status,
      final List<DisputeMessage> messages = const <DisputeMessage>[],
      this.resolutionNotes,
      this.createdAt,
      this.resolvedAt})
      : _attachments = attachments,
        _messages = messages;

  factory _$DisputeModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DisputeModelImplFromJson(json);

  @override
  final String id;
  @override
  final String orderId;
  @override
  final String customerId;
  @override
  final String customerName;
  @override
  final String reason;
  @override
  final String description;
  final List<String> _attachments;
  @override
  @JsonKey()
  List<String> get attachments {
    if (_attachments is EqualUnmodifiableListView) return _attachments;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_attachments);
  }

  @override
  final String status;
  final List<DisputeMessage> _messages;
  @override
  @JsonKey()
  List<DisputeMessage> get messages {
    if (_messages is EqualUnmodifiableListView) return _messages;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messages);
  }

  @override
  final String? resolutionNotes;
  @override
  final DateTime? createdAt;
  @override
  final DateTime? resolvedAt;

  @override
  String toString() {
    return 'DisputeModel(id: $id, orderId: $orderId, customerId: $customerId, customerName: $customerName, reason: $reason, description: $description, attachments: $attachments, status: $status, messages: $messages, resolutionNotes: $resolutionNotes, createdAt: $createdAt, resolvedAt: $resolvedAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DisputeModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.orderId, orderId) || other.orderId == orderId) &&
            (identical(other.customerId, customerId) ||
                other.customerId == customerId) &&
            (identical(other.customerName, customerName) ||
                other.customerName == customerName) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.description, description) ||
                other.description == description) &&
            const DeepCollectionEquality()
                .equals(other._attachments, _attachments) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality().equals(other._messages, _messages) &&
            (identical(other.resolutionNotes, resolutionNotes) ||
                other.resolutionNotes == resolutionNotes) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt) &&
            (identical(other.resolvedAt, resolvedAt) ||
                other.resolvedAt == resolvedAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      orderId,
      customerId,
      customerName,
      reason,
      description,
      const DeepCollectionEquality().hash(_attachments),
      status,
      const DeepCollectionEquality().hash(_messages),
      resolutionNotes,
      createdAt,
      resolvedAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DisputeModelImplCopyWith<_$DisputeModelImpl> get copyWith =>
      __$$DisputeModelImplCopyWithImpl<_$DisputeModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DisputeModelImplToJson(
      this,
    );
  }
}

abstract class _DisputeModel implements DisputeModel {
  const factory _DisputeModel(
      {required final String id,
      required final String orderId,
      required final String customerId,
      required final String customerName,
      required final String reason,
      required final String description,
      final List<String> attachments,
      required final String status,
      final List<DisputeMessage> messages,
      final String? resolutionNotes,
      final DateTime? createdAt,
      final DateTime? resolvedAt}) = _$DisputeModelImpl;

  factory _DisputeModel.fromJson(Map<String, dynamic> json) =
      _$DisputeModelImpl.fromJson;

  @override
  String get id;
  @override
  String get orderId;
  @override
  String get customerId;
  @override
  String get customerName;
  @override
  String get reason;
  @override
  String get description;
  @override
  List<String> get attachments;
  @override
  String get status;
  @override
  List<DisputeMessage> get messages;
  @override
  String? get resolutionNotes;
  @override
  DateTime? get createdAt;
  @override
  DateTime? get resolvedAt;
  @override
  @JsonKey(ignore: true)
  _$$DisputeModelImplCopyWith<_$DisputeModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

DisputeMessage _$DisputeMessageFromJson(Map<String, dynamic> json) {
  return _DisputeMessage.fromJson(json);
}

/// @nodoc
mixin _$DisputeMessage {
  String get senderId => throw _privateConstructorUsedError;
  String get senderRole => throw _privateConstructorUsedError;
  String get message => throw _privateConstructorUsedError;
  DateTime? get createdAt => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $DisputeMessageCopyWith<DisputeMessage> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DisputeMessageCopyWith<$Res> {
  factory $DisputeMessageCopyWith(
          DisputeMessage value, $Res Function(DisputeMessage) then) =
      _$DisputeMessageCopyWithImpl<$Res, DisputeMessage>;
  @useResult
  $Res call(
      {String senderId,
      String senderRole,
      String message,
      DateTime? createdAt});
}

/// @nodoc
class _$DisputeMessageCopyWithImpl<$Res, $Val extends DisputeMessage>
    implements $DisputeMessageCopyWith<$Res> {
  _$DisputeMessageCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderId = null,
    Object? senderRole = null,
    Object? message = null,
    Object? createdAt = freezed,
  }) {
    return _then(_value.copyWith(
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      senderRole: null == senderRole
          ? _value.senderRole
          : senderRole // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$DisputeMessageImplCopyWith<$Res>
    implements $DisputeMessageCopyWith<$Res> {
  factory _$$DisputeMessageImplCopyWith(_$DisputeMessageImpl value,
          $Res Function(_$DisputeMessageImpl) then) =
      __$$DisputeMessageImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String senderId,
      String senderRole,
      String message,
      DateTime? createdAt});
}

/// @nodoc
class __$$DisputeMessageImplCopyWithImpl<$Res>
    extends _$DisputeMessageCopyWithImpl<$Res, _$DisputeMessageImpl>
    implements _$$DisputeMessageImplCopyWith<$Res> {
  __$$DisputeMessageImplCopyWithImpl(
      _$DisputeMessageImpl _value, $Res Function(_$DisputeMessageImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? senderId = null,
    Object? senderRole = null,
    Object? message = null,
    Object? createdAt = freezed,
  }) {
    return _then(_$DisputeMessageImpl(
      senderId: null == senderId
          ? _value.senderId
          : senderId // ignore: cast_nullable_to_non_nullable
              as String,
      senderRole: null == senderRole
          ? _value.senderRole
          : senderRole // ignore: cast_nullable_to_non_nullable
              as String,
      message: null == message
          ? _value.message
          : message // ignore: cast_nullable_to_non_nullable
              as String,
      createdAt: freezed == createdAt
          ? _value.createdAt
          : createdAt // ignore: cast_nullable_to_non_nullable
              as DateTime?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$DisputeMessageImpl implements _DisputeMessage {
  const _$DisputeMessageImpl(
      {required this.senderId,
      required this.senderRole,
      required this.message,
      this.createdAt});

  factory _$DisputeMessageImpl.fromJson(Map<String, dynamic> json) =>
      _$$DisputeMessageImplFromJson(json);

  @override
  final String senderId;
  @override
  final String senderRole;
  @override
  final String message;
  @override
  final DateTime? createdAt;

  @override
  String toString() {
    return 'DisputeMessage(senderId: $senderId, senderRole: $senderRole, message: $message, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DisputeMessageImpl &&
            (identical(other.senderId, senderId) ||
                other.senderId == senderId) &&
            (identical(other.senderRole, senderRole) ||
                other.senderRole == senderRole) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.createdAt, createdAt) ||
                other.createdAt == createdAt));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, senderId, senderRole, message, createdAt);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$DisputeMessageImplCopyWith<_$DisputeMessageImpl> get copyWith =>
      __$$DisputeMessageImplCopyWithImpl<_$DisputeMessageImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DisputeMessageImplToJson(
      this,
    );
  }
}

abstract class _DisputeMessage implements DisputeMessage {
  const factory _DisputeMessage(
      {required final String senderId,
      required final String senderRole,
      required final String message,
      final DateTime? createdAt}) = _$DisputeMessageImpl;

  factory _DisputeMessage.fromJson(Map<String, dynamic> json) =
      _$DisputeMessageImpl.fromJson;

  @override
  String get senderId;
  @override
  String get senderRole;
  @override
  String get message;
  @override
  DateTime? get createdAt;
  @override
  @JsonKey(ignore: true)
  _$$DisputeMessageImplCopyWith<_$DisputeMessageImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
