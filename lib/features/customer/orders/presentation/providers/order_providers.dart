import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eyewear_shop/data/models/order_model.dart';
import 'package:eyewear_shop/data/repositories/order_repository.dart';
import 'package:eyewear_shop/providers/app_providers.dart';

final _orderRepository = OrderRepository();

final myOrdersProvider = FutureProvider.family<OrderResults, OrdersFilter>(
  (ref, filter) async {
    final userAsync = ref.watch(currentUserProvider);
    final customerId = userAsync.whenOrNull(data: (u) => u?.id);
    if (customerId == null) {
      return const OrderResults(orders: [], hasMore: false);
    }
    return _orderRepository.getOrdersByCustomer(
      customerId,
      pageSize: filter.pageSize,
      lastDocument: filter.lastDocument,
    );
  },
);

final orderDetailProvider = FutureProvider.family<OrderModel, String>(
  (ref, orderId) async {
    return _orderRepository.getOrderById(orderId);
  },
);

final activeOrdersCountProvider = Provider<int>((ref) {
  final userAsync = ref.watch(currentUserProvider);
  final customerId = userAsync.whenOrNull(data: (u) => u?.id);
  if (customerId == null) return 0;

  final ordersAsync = ref.watch(
    myOrdersProvider(const OrdersFilter()),
  );
  return ordersAsync.whenOrNull(
    data: (results) => results.orders
        .where((o) => !['delivered', 'cancelled', 'returned'].contains(o.status))
        .length,
  ) ?? 0;
});

class OrdersFilter {
  final int pageSize;
  final dynamic lastDocument;

  const OrdersFilter({this.pageSize = 20, this.lastDocument});

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is OrdersFilter &&
          pageSize == other.pageSize &&
          lastDocument == other.lastDocument;

  @override
  int get hashCode => pageSize.hashCode ^ lastDocument.hashCode;
}
