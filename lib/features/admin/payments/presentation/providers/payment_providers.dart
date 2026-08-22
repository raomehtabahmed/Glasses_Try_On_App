import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/payment_model.dart';
import 'package:eyewear_shop/data/repositories/payment_repository.dart';

final pendingPaymentsProvider = FutureProvider<List<PaymentModel>>((ref) async {
  final repo = PaymentRepository();
  try {
    final results = await repo.getPendingPayments(pageSize: 50);
    return results.payments;
  } catch (_) {
    return [];
  }
});

final completedPaymentsFilterProvider = StateProvider<String?>((ref) => null);

final completedPaymentsProvider =
    FutureProvider<List<PaymentModel>>((ref) async {
  final repo = PaymentRepository();
  try {
    final results = await repo.getAllPayments(pageSize: 50);
    return results.payments
        .where((p) => p.status == 'confirmed' || p.status == 'completed')
        .toList();
  } catch (_) {
    return [];
  }
});

final confirmPaymentProvider =
    FutureProvider.family<bool, Map<String, String>>((ref, params) async {
  final repo = PaymentRepository();
  await repo.confirmPayment(
    paymentId: params['paymentId']!,
    adminUid: params['adminId']!,
    note: params['note'],
  );
  return true;
});
