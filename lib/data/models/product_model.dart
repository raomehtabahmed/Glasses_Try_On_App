import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_model.freezed.dart';
part 'product_model.g.dart';

@freezed
class ProductModel with _$ProductModel {
  const factory ProductModel({
    required String id,
    required String name,
    required String brand,
    required String description,
    required String category,
    required double basePrice,
    required List<String> images,
    String? frameAssetForTryOn,
    @Default(<LensOption>[]) List<LensOption> lensOptions,
    required Stock stock,
    @Default(false) bool isPublished,
    String? shopId,
    DateTime? createdAt,
    DateTime? updatedAt,
    @Default(false) bool isFeatured,
    @Default(0) int soldCount,
    String? frameShape,
    String? gender,
  }) = _ProductModel;

  factory ProductModel.fromJson(Map<String, dynamic> json) => _$ProductModelFromJson(json);
}

@freezed
class LensOption with _$LensOption {
  const factory LensOption({
    required String id,
    required String name,
    required double priceModifier,
    String? description,
  }) = _LensOption;

  factory LensOption.fromJson(Map<String, dynamic> json) => _$LensOptionFromJson(json);
}

@freezed
class Stock with _$Stock {
  const factory Stock({
    required int quantity,
    required String sku,
    @Default(5) int lowStockThreshold,
  }) = _Stock;

  factory Stock.fromJson(Map<String, dynamic> json) => _$StockFromJson(json);
}
