import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_model.freezed.dart';
part 'payment_model.g.dart';

@freezed
class PaymentModel with _$PaymentModel {
  const factory PaymentModel({
    required String id,
    required String orderId,
    required String customerId,
    required String method,
    required String status,
    required double amount,
    String? transactionRef,
    String? confirmedByAdminId,
    Map<String, dynamic>? gatewayResponse,
    DateTime? createdAt,
    DateTime? confirmedAt,
  }) = _PaymentModel;

  factory PaymentModel.fromJson(Map<String, dynamic> json) => _$PaymentModelFromJson(json);
}
