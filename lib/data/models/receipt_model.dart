import 'package:freezed_annotation/freezed_annotation.dart';

part 'receipt_model.freezed.dart';
part 'receipt_model.g.dart';

@freezed
class ReceiptModel with _$ReceiptModel {
  const factory ReceiptModel({
    required String id,
    required String orderId,
    required String customerName,
    required String customerPhone,
    required List<ReceiptItem> items,
    required double totalAmount,
    required String paymentMethod,
    String? prescriptionSummary,
    required DateTime printedAt,
    String? printedBy,
  }) = _ReceiptModel;

  factory ReceiptModel.fromJson(Map<String, dynamic> json) => _$ReceiptModelFromJson(json);
}

@freezed
class ReceiptItem with _$ReceiptItem {
  const factory ReceiptItem({
    required String productName,
    String? lensOption,
    required int qty,
    required double price,
  }) = _ReceiptItem;

  factory ReceiptItem.fromJson(Map<String, dynamic> json) => _$ReceiptItemFromJson(json);
}
