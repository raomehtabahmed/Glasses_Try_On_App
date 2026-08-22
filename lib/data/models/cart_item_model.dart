import 'package:freezed_annotation/freezed_annotation.dart';

part 'cart_item_model.freezed.dart';
part 'cart_item_model.g.dart';

@freezed
class CartItemModel with _$CartItemModel {
  const factory CartItemModel({
    required String productId,
    required String productName,
    required String productImage,
    required String? selectedLensOptionId,
    required String? selectedLensOptionName,
    required double unitPrice,
    required double lensPriceModifier,
    @Default(1) int quantity,
    required DateTime addedAt,
  }) = _CartItemModel;

  factory CartItemModel.fromJson(Map<String, dynamic> json) => _$CartItemModelFromJson(json);

  const CartItemModel._();

  double get totalPrice => (unitPrice + lensPriceModifier) * quantity;
}
