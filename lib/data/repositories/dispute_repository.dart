import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eyewear_shop/data/models/dispute_model.dart';

class DisputeRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createDispute(DisputeModel dispute) async {
    try {
      final docRef = _firestore.collection('disputes').doc();
      final newDispute = dispute.copyWith(id: docRef.id);
      await docRef.set(newDispute.toJson());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create dispute: $e');
    }
  }

  Future<DisputeResults> getDisputesByCustomer(
    String customerId, {
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('disputes')
          .where('customerId', isEqualTo: customerId)
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final disputes = snapshot.docs
          .map((doc) => DisputeModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return DisputeResults(
        disputes: disputes,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get disputes by customer: $e');
    }
  }

  Future<DisputeResults> getOpenDisputes({
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('disputes')
          .where('status', whereIn: ['open', 'in_progress'])
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final disputes = snapshot.docs
          .map((doc) => DisputeModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return DisputeResults(
        disputes: disputes,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get open disputes: $e');
    }
  }

  Future<DisputeModel> getDisputeById(String disputeId) async {
    try {
      final doc = await _firestore.collection('disputes').doc(disputeId).get();
      if (!doc.exists) {
        throw Exception('Dispute not found');
      }
      return DisputeModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get dispute: $e');
    }
  }

  Future<void> updateDisputeStatus({
    required String disputeId,
    required String status,
    String? note,
  }) async {
    try {
      final updateData = <String, dynamic>{
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (note != null) updateData['note'] = note;

      await _firestore.collection('disputes').doc(disputeId).update(updateData);
    } catch (e) {
      throw Exception('Failed to update dispute status: $e');
    }
  }

  Future<void> addDisputeMessage({
    required String disputeId,
    required String senderId,
    required String senderRole,
    required String message,
    List<String>? attachments,
  }) async {
    try {
      await _firestore
          .collection('disputes')
          .doc(disputeId)
          .collection('messages')
          .add({
        'senderId': senderId,
        'senderRole': senderRole,
        'message': message,
        'attachments': attachments ?? [],
        'createdAt': FieldValue.serverTimestamp(),
      });

      await _firestore.collection('disputes').doc(disputeId).update({
        'lastMessage': message,
        'lastMessageAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to add dispute message: $e');
    }
  }

  Future<void> resolveDispute({
    required String disputeId,
    required String resolution,
    required String resolvedBy,
  }) async {
    try {
      await _firestore.collection('disputes').doc(disputeId).update({
        'status': 'resolved',
        'resolution': resolution,
        'resolvedBy': resolvedBy,
        'resolvedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to resolve dispute: $e');
    }
  }

  Future<void> rejectDispute({
    required String disputeId,
    required String reason,
    required String rejectedBy,
  }) async {
    try {
      await _firestore.collection('disputes').doc(disputeId).update({
        'status': 'rejected',
        'rejectionReason': reason,
        'rejectedBy': rejectedBy,
        'rejectedAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to reject dispute: $e');
    }
  }
}

class DisputeResults {
  final List<DisputeModel> disputes;
  final DocumentSnapshot? lastDocument;
  final bool hasMore;

  const DisputeResults({
    required this.disputes,
    this.lastDocument,
    required this.hasMore,
  });
}
