import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/order_model.dart';
import 'package:eyewear_shop/data/repositories/order_repository.dart';

class OrdersFilter {
  final String? status;
  final int page;

  const OrdersFilter({this.status, this.page = 1});

  OrdersFilter copyWith({String? status, int? page}) {
    return OrdersFilter(
      status: status ?? this.status,
      page: page ?? this.page,
    );
  }
}

final adminOrdersProvider =
    FutureProvider.family<OrderResults, OrdersFilter>((ref, filter) async {
  final repo = OrderRepository();
  if (filter.status != null && filter.status!.isNotEmpty) {
    return repo.getOrdersByStatus(filter.status!, pageSize: 20);
  }
  return repo.getAllOrders(pageSize: 20);
});

final updateOrderStatusProvider =
    FutureProvider.family<bool, Map<String, String>>((ref, params) async {
  final repo = OrderRepository();
  await repo.updateOrderStatus(
    orderId: params['orderId']!,
    status: params['status']!,
    note: params['note'],
  );
  return true;
});

final orderDetailForAdminProvider =
    FutureProvider.family<OrderModel, String>((ref, orderId) async {
  final repo = OrderRepository();
  return repo.getOrderById(orderId);
});
