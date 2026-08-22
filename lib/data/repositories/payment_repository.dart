import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eyewear_shop/data/models/payment_model.dart';

class PaymentRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createPayment(PaymentModel payment) async {
    try {
      final docRef = _firestore.collection('payments').doc();
      final newPayment = payment.copyWith(id: docRef.id);
      await docRef.set(newPayment.toJson());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create payment: $e');
    }
  }

  Future<PaymentModel> getPaymentById(String paymentId) async {
    try {
      final doc = await _firestore.collection('payments').doc(paymentId).get();
      if (!doc.exists) {
        throw Exception('Payment not found');
      }
      return PaymentModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get payment: $e');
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
          .map((doc) => PaymentModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get payments by order: $e');
    }
  }

  Future<PaymentResults> getPendingPayments({
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('payments')
          .where('status', isEqualTo: 'pending')
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final payments = snapshot.docs
          .map((doc) => PaymentModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return PaymentResults(
        payments: payments,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get pending payments: $e');
    }
  }

  Future<PaymentResults> getAllPayments({
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('payments')
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final payments = snapshot.docs
          .map((doc) => PaymentModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return PaymentResults(
        payments: payments,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get all payments: $e');
    }
  }

  Future<void> confirmPayment({
    required String paymentId,
    required String adminUid,
    String? transactionId,
    String? note,
  }) async {
    try {
      await _firestore.collection('payments').doc(paymentId).update({
        'status': 'confirmed',
        'confirmedBy': adminUid,
        'confirmedAt': FieldValue.serverTimestamp(),
        'transactionId': transactionId,
        'note': note,
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to confirm payment: $e');
    }
  }

  Future<void> updatePaymentStatus({
    required String paymentId,
    required String status,
    String? transactionId,
    String? note,
  }) async {
    try {
      final updateData = <String, dynamic>{
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (transactionId != null) updateData['transactionId'] = transactionId;
      if (note != null) updateData['note'] = note;

      await _firestore.collection('payments').doc(paymentId).update(updateData);
    } catch (e) {
      throw Exception('Failed to update payment status: $e');
    }
  }
}

class PaymentResults {
  final List<PaymentModel> payments;
  final DocumentSnapshot? lastDocument;
  final bool hasMore;

  const PaymentResults({
    required this.payments,
    this.lastDocument,
    required this.hasMore,
  });
}
