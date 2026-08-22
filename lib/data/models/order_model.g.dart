// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$OrderModelImpl _$$OrderModelImplFromJson(Map<String, dynamic> json) =>
    _$OrderModelImpl(
      id: json['id'] as String,
      customerId: json['customerId'] as String,
      customerName: json['customerName'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => OrderItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      prescription: PrescriptionModel.fromJson(
          json['prescription'] as Map<String, dynamic>),
      status: json['status'] as String,
      paymentId: json['paymentId'] as String,
      shippingAddress: json['shippingAddress'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      receiptPrinted: json['receiptPrinted'] as bool? ?? false,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      notes: json['notes'] as String?,
      trackingNumber: json['trackingNumber'] as String?,
    );

Map<String, dynamic> _$$OrderModelImplToJson(_$OrderModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'items': instance.items,
      'prescription': instance.prescription,
      'status': instance.status,
      'paymentId': instance.paymentId,
      'shippingAddress': instance.shippingAddress,
      'totalAmount': instance.totalAmount,
      'receiptPrinted': instance.receiptPrinted,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'notes': instance.notes,
      'trackingNumber': instance.trackingNumber,
    };

_$OrderItemImpl _$$OrderItemImplFromJson(Map<String, dynamic> json) =>
    _$OrderItemImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      lensOptionId: json['lensOptionId'] as String?,
      lensOptionName: json['lensOptionName'] as String?,
      qty: (json['qty'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$$OrderItemImplToJson(_$OrderItemImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'lensOptionId': instance.lensOptionId,
      'lensOptionName': instance.lensOptionName,
      'qty': instance.qty,
      'price': instance.price,
    };
