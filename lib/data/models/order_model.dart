import 'package:freezed_annotation/freezed_annotation.dart';
import 'prescription_model.dart';

part 'order_model.freezed.dart';
part 'order_model.g.dart';

@freezed
class OrderModel with _$OrderModel {
  const factory OrderModel({
    required String id,
    required String customerId,
    required String customerName,
    required List<OrderItem> items,
    required PrescriptionModel prescription,
    required String status,
    required String paymentId,
    required String shippingAddress,
    required double totalAmount,
    @Default(false) bool receiptPrinted,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? notes,
    String? trackingNumber,
  }) = _OrderModel;

  factory OrderModel.fromJson(Map<String, dynamic> json) => _$OrderModelFromJson(json);
}

@freezed
class OrderItem with _$OrderItem {
  const factory OrderItem({
    required String productId,
    required String productName,
    String? lensOptionId,
    String? lensOptionName,
    required int qty,
    required double price,
  }) = _OrderItem;

  factory OrderItem.fromJson(Map<String, dynamic> json) => _$OrderItemFromJson(json);
}
