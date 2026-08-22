import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eyewear_shop/data/models/order_model.dart';

class OrderRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<String> createOrder(OrderModel order) async {
    try {
      final docRef = _firestore.collection('orders').doc();
      final newOrder = order.copyWith(id: docRef.id);
      await docRef.set(newOrder.toJson());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create order: $e');
    }
  }

  Future<OrderModel> getOrderById(String orderId) async {
    try {
      final doc = await _firestore.collection('orders').doc(orderId).get();
      if (!doc.exists) {
        throw Exception('Order not found');
      }
      return OrderModel.fromJson(doc.data() as Map<String, dynamic>);
    } catch (e) {
      throw Exception('Failed to get order: $e');
    }
  }

  Future<OrderResults> getOrdersByCustomer(
    String customerId, {
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('orders')
          .where('customerId', isEqualTo: customerId)
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final orders = snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return OrderResults(
        orders: orders,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get orders by customer: $e');
    }
  }

  Future<OrderResults> getOrdersByStatus(
    String status, {
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('orders')
          .where('status', isEqualTo: status)
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final orders = snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return OrderResults(
        orders: orders,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get orders by status: $e');
    }
  }

  Future<void> updateOrderStatus({
    required String orderId,
    required String status,
    String? note,
  }) async {
    try {
      final updateData = <String, dynamic>{
        'status': status,
        'updatedAt': FieldValue.serverTimestamp(),
      };
      if (note != null) updateData['note'] = note;

      await _firestore.collection('orders').doc(orderId).update(updateData);

      await _firestore
          .collection('orders')
          .doc(orderId)
          .collection('statusHistory')
          .add({
        'status': status,
        'note': note,
        'createdAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to update order status: $e');
    }
  }

  Future<OrderResults> getAllOrders({
    int pageSize = 20,
    DocumentSnapshot? lastDocument,
  }) async {
    try {
      Query query = _firestore
          .collection('orders')
          .orderBy('createdAt', descending: true);

      if (lastDocument != null) {
        query = query.startAfterDocument(lastDocument);
      }

      query = query.limit(pageSize);

      final snapshot = await query.get();
      final orders = snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();

      return OrderResults(
        orders: orders,
        lastDocument: snapshot.docs.isNotEmpty ? snapshot.docs.last : null,
        hasMore: snapshot.docs.length == pageSize,
      );
    } catch (e) {
      throw Exception('Failed to get all orders: $e');
    }
  }

  Future<List<OrderModel>> getRecentOrders({int limit = 5}) async {
    try {
      final snapshot = await _firestore
          .collection('orders')
          .orderBy('createdAt', descending: true)
          .limit(limit)
          .get();

      return snapshot.docs
          .map((doc) => OrderModel.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Failed to get recent orders: $e');
    }
  }

  Future<void> markReceiptPrinted(String orderId) async {
    try {
      await _firestore.collection('orders').doc(orderId).update({
        'receiptPrinted': true,
        'receiptPrintedAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Failed to mark receipt as printed: $e');
    }
  }
}

class OrderResults {
  final List<OrderModel> orders;
  final DocumentSnapshot? lastDocument;
  final bool hasMore;

  const OrderResults({
    required this.orders,
    this.lastDocument,
    required this.hasMore,
  });
}
