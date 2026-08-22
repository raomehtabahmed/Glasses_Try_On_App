// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cart_item_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CartItemModelImpl _$$CartItemModelImplFromJson(Map<String, dynamic> json) =>
    _$CartItemModelImpl(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      productImage: json['productImage'] as String,
      selectedLensOptionId: json['selectedLensOptionId'] as String?,
      selectedLensOptionName: json['selectedLensOptionName'] as String?,
      unitPrice: (json['unitPrice'] as num).toDouble(),
      lensPriceModifier: (json['lensPriceModifier'] as num).toDouble(),
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      addedAt: DateTime.parse(json['addedAt'] as String),
    );

Map<String, dynamic> _$$CartItemModelImplToJson(_$CartItemModelImpl instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'productName': instance.productName,
      'productImage': instance.productImage,
      'selectedLensOptionId': instance.selectedLensOptionId,
      'selectedLensOptionName': instance.selectedLensOptionName,
      'unitPrice': instance.unitPrice,
      'lensPriceModifier': instance.lensPriceModifier,
      'quantity': instance.quantity,
      'addedAt': instance.addedAt.toIso8601String(),
    };
