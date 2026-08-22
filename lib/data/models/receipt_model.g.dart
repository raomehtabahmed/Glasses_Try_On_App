// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'receipt_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ReceiptModelImpl _$$ReceiptModelImplFromJson(Map<String, dynamic> json) =>
    _$ReceiptModelImpl(
      id: json['id'] as String,
      orderId: json['orderId'] as String,
      customerName: json['customerName'] as String,
      customerPhone: json['customerPhone'] as String,
      items: (json['items'] as List<dynamic>)
          .map((e) => ReceiptItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalAmount: (json['totalAmount'] as num).toDouble(),
      paymentMethod: json['paymentMethod'] as String,
      prescriptionSummary: json['prescriptionSummary'] as String?,
      printedAt: DateTime.parse(json['printedAt'] as String),
      printedBy: json['printedBy'] as String?,
    );

Map<String, dynamic> _$$ReceiptModelImplToJson(_$ReceiptModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'orderId': instance.orderId,
      'customerName': instance.customerName,
      'customerPhone': instance.customerPhone,
      'items': instance.items,
      'totalAmount': instance.totalAmount,
      'paymentMethod': instance.paymentMethod,
      'prescriptionSummary': instance.prescriptionSummary,
      'printedAt': instance.printedAt.toIso8601String(),
      'printedBy': instance.printedBy,
    };

_$ReceiptItemImpl _$$ReceiptItemImplFromJson(Map<String, dynamic> json) =>
    _$ReceiptItemImpl(
      productName: json['productName'] as String,
      lensOption: json['lensOption'] as String?,
      qty: (json['qty'] as num).toInt(),
      price: (json['price'] as num).toDouble(),
    );

Map<String, dynamic> _$$ReceiptItemImplToJson(_$ReceiptItemImpl instance) =>
    <String, dynamic>{
      'productName': instance.productName,
      'lensOption': instance.lensOption,
      'qty': instance.qty,
      'price': instance.price,
    };
