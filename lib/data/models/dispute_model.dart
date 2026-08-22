import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispute_model.freezed.dart';
part 'dispute_model.g.dart';

@freezed
class DisputeModel with _$DisputeModel {
  const factory DisputeModel({
    required String id,
    required String orderId,
    required String customerId,
    required String customerName,
    required String reason,
    required String description,
    @Default(<String>[]) List<String> attachments,
    required String status,
    @Default(<DisputeMessage>[]) List<DisputeMessage> messages,
    String? resolutionNotes,
    DateTime? createdAt,
    DateTime? resolvedAt,
  }) = _DisputeModel;

  factory DisputeModel.fromJson(Map<String, dynamic> json) => _$DisputeModelFromJson(json);
}

@freezed
class DisputeMessage with _$DisputeMessage {
  const factory DisputeMessage({
    required String senderId,
    required String senderRole,
    required String message,
    DateTime? createdAt,
  }) = _DisputeMessage;

  factory DisputeMessage.fromJson(Map<String, dynamic> json) => _$DisputeMessageFromJson(json);
}
