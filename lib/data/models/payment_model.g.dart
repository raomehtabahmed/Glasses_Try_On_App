// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PaymentModelImpl _$$PaymentModelImplFromJson(Map<String, dynamic> json) =>
    _$PaymentModelImpl(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      customerId: json['customerId'] as String,
      method: json['method'] as String,
      status: json['status'] as String,
      amount: (json['amount'] as num).toDouble(),
      transactionRef: json['transactionRef'] as String?,
      confirmedByAdminId: json['confirmedByAdminId'] as String?,
      gatewayResponse: json['gatewayResponse'] as Map<String, dynamic>?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      confirmedAt: json['confirmedAt'] == null
          ? null
          : DateTime.parse(json['confirmedAt'] as String),
    );

Map<String, dynamic> _$$PaymentModelImplToJson(_$PaymentModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'customerId': instance.customerId,
      'method': instance.method,
      'status': instance.status,
      'amount': instance.amount,
      'transactionRef': instance.transactionRef,
      'confirmedByAdminId': instance.confirmedByAdminId,
      'gatewayResponse': instance.gatewayResponse,
      'createdAt': instance.createdAt?.toIso8601String(),
      'confirmedAt': instance.confirmedAt?.toIso8601String(),
    };
