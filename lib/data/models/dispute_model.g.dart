// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispute_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DisputeModelImpl _$$DisputeModelImplFromJson(Map<String, dynamic> json) =>
    _$DisputeModelImpl(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String,
      reason: json['reason'] as String,
      description: json['description'] as String,
      attachments: (json['attachments'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const <String>[],
      status: json['status'] as String,
      messages: (json['messages'] as List<dynamic>?)
              ?.map((e) => DisputeMessage.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <DisputeMessage>[],
      resolutionNotes: json['resolutionNotes'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      resolvedAt: json['resolvedAt'] == null
          ? null
          : DateTime.parse(json['resolvedAt'] as String),
    );

Map<String, dynamic> _$$DisputeModelImplToJson(_$DisputeModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'reason': instance.reason,
      'description': instance.description,
      'attachments': instance.attachments,
      'status': instance.status,
      'messages': instance.messages,
      'resolutionNotes': instance.resolutionNotes,
      'createdAt': instance.createdAt?.toIso8601String(),
      'resolvedAt': instance.resolvedAt?.toIso8601String(),
    };

_$DisputeMessageImpl _$$DisputeMessageImplFromJson(Map<String, dynamic> json) =>
    _$DisputeMessageImpl(
      senderId: json['senderId'] as String,
      senderRole: json['senderRole'] as String,
      message: json['message'] as String,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
    );

Map<String, dynamic> _$$DisputeMessageImplToJson(
        _$DisputeMessageImpl instance) =>
    <String, dynamic>{
      'senderId': instance.senderId,
      'senderRole': instance.senderRole,
      'message': instance.message,
      'createdAt': instance.createdAt?.toIso8601String(),
    };
