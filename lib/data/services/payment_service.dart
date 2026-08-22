import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eyewear_shop/data/models/payment_model.dart';

class PaymentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createPaymentRecord(PaymentModel payment) async {
    try {
      await _firestore
          .collection('payments')
          .doc(payment.id)
          .set(payment.toJson());
    } catch (e) {
      throw Exception('Failed to create payment record: $e');
    }
  }

  Future<String> initiateJazzCashCheckout({
    required String orderId,
    required double amount,
    required String customerPhone,
    String? customerEmail,
  }) async {
    try {
      final docRef = _firestore.collection('payments').doc();
      final paymentId = docRef.id;

      await docRef.set({
        'id': paymentId,
        'orderId': orderId,
        'method': 'jazzcash',
        'amount': amount,
        'status': 'pending',
        'customerPhone': customerPhone,
        'customerEmail': customerEmail,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // In production, call JazzCash API to get checkout URL
      // For now, return a placeholder URL with parameters
      final checkoutUrl = Uri(
        scheme: 'https',
        host: 'sandbox.jazzcash.com.pk',
        path: '/ApplicationAPI/Payment/DoTransaction',
        queryParameters: {
          'paymentId': paymentId,
          'orderId': orderId,
          'amount': amount.toStringAsFixed(2),
          'phone': customerPhone,
        },
      ).toString();

      return checkoutUrl;
    } catch (e) {
      throw Exception('Failed to initiate JazzCash checkout: $e');
    }
  }

  Future<String> initiateEasyPaisaCheckout({
    required String orderId,
    required double amount,
    required String customerPhone,
    String? customerEmail,
  }) async {
    try {
      final docRef = _firestore.collection('payments').doc();
      final paymentId = docRef.id;

      await docRef.set({
        'id': paymentId,
        'orderId': orderId,
        'method': 'easypaisa',
        'amount': amount,
        'status': 'pending',
        'customerPhone': customerPhone,
        'customerEmail': customerEmail,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      // In production, call EasyPaisa API to get checkout URL
      final checkoutUrl = Uri(
        scheme: 'https',
        host: 'sandbox.easypaisa.com.pk',
        path: '/api/InteractivePayment/StartInAppPayment',
        queryParameters: {
          'paymentId': paymentId,
          'orderId': orderId,
          'amount': amount.toStringAsFixed(2),
          'phone': customerPhone,
        },
      ).toString();

      return checkoutUrl;
    } catch (e) {
      throw Exception('Failed to initiate EasyPaisa checkout: $e');
    }
  }

  Future<void> updatePaymentStatus({
    required String paymentId,
    required String status,
    String? transactionId,
    Map<String, dynamic>? metadata,
  }) async {
    // This should only be called from Cloud Function or admin backend
    // In production, enforce this via Firestore Security Rules
    try {
      final updateData = <String, dynamic>{
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (transactionId != null) updateData['transactionId'] = transactionId;
      if (metadata != null) updateData['metadata'] = metadata;

      await _firestore.collection('payments').doc(paymentId).update(updateData);
    } catch (e) {
      throw Exception('Failed to update payment status: $e');
    }
  }

  Future<List<PaymentModel>> getPaymentsByOrder(String orderId) async {
    try {
      final snapshot = await _firestore
          .collection('payments')
          .where('orderId', isEqualTo: orderId)
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => PaymentModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to get payments by order: $e');
    }
  }

  Future<List<PaymentModel>> getPendingPayments() async {
    try {
      final snapshot = await _firestore
          .collection('payments')
          .where('status', isEqualTo: 'pending')
          .orderBy('createdAt', descending: true)
          .get();

      return snapshot.docs
          .map((doc) => PaymentModel.fromJson(doc.data()))
          .toList();
    } catch (e) {
      throw Exception('Failed to get pending payments: $e');
    }
  }
}
