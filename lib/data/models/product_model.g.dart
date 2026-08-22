// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ProductModelImpl _$$ProductModelImplFromJson(Map<String, dynamic> json) =>
    _$ProductModelImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      brand: json['brand'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      basePrice: (json['basePrice'] as num).toDouble(),
      images:
          (json['images'] as List<dynamic>).map((e) => e as String).toList(),
      frameAssetForTryOn: json['frameAssetForTryOn'] as String?,
      lensOptions: (json['lensOptions'] as List<dynamic>?)
              ?.map((e) => LensOption.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const <LensOption>[],
      stock: Stock.fromJson(json['stock'] as Map<String, dynamic>),
      isPublished: json['isPublished'] as bool? ?? false,
      shopId: json['shopId'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      isFeatured: json['isFeatured'] as bool? ?? false,
      soldCount: (json['soldCount'] as num?)?.toInt() ?? 0,
      frameShape: json['frameShape'] as String?,
      gender: json['gender'] as String?,
    );

Map<String, dynamic> _$$ProductModelImplToJson(_$ProductModelImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'brand': instance.brand,
      'description': instance.description,
      'category': instance.category,
      'basePrice': instance.basePrice,
      'images': instance.images,
      'frameAssetForTryOn': instance.frameAssetForTryOn,
      'lensOptions': instance.lensOptions,
      'stock': instance.stock,
      'isPublished': instance.isPublished,
      'shopId': instance.shopId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'isFeatured': instance.isFeatured,
      'soldCount': instance.soldCount,
      'frameShape': instance.frameShape,
      'gender': instance.gender,
    };

_$LensOptionImpl _$$LensOptionImplFromJson(Map<String, dynamic> json) =>
    _$LensOptionImpl(
      id: json['id'] as String,
      name: json['name'] as String,
      priceModifier: (json['priceModifier'] as num).toDouble(),
      description: json['description'] as String?,
    );

Map<String, dynamic> _$$LensOptionImplToJson(_$LensOptionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'priceModifier': instance.priceModifier,
      'description': instance.description,
    };

_$StockImpl _$$StockImplFromJson(Map<String, dynamic> json) => _$StockImpl(
      quantity: (json['quantity'] as num).toInt(),
      sku: json['sku'] as String,
      lowStockThreshold: (json['lowStockThreshold'] as num?)?.toInt() ?? 5,
    );

Map<String, dynamic> _$$StockImplToJson(_$StockImpl instance) =>
    <String, dynamic>{
      'quantity': instance.quantity,
      'sku': instance.sku,
      'lowStockThreshold': instance.lowStockThreshold,
    };
