import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/data/models/order_model.dart';
import 'package:eyewear_shop/data/repositories/order_repository.dart';

class DashboardStats {
  final int todaysOrdersCount;
  final int pendingPaymentsCount;
  final double pendingPaymentsAmount;
  final int lowStockCount;
  final int openDisputesCount;
  final double todaysRevenue;
  final double weekRevenue;
  final double monthRevenue;

  const DashboardStats({
    required this.todaysOrdersCount,
    required this.pendingPaymentsCount,
    required this.pendingPaymentsAmount,
    required this.lowStockCount,
    required this.openDisputesCount,
    required this.todaysRevenue,
    required this.weekRevenue,
    required this.monthRevenue,
  });
}

final todaysOrdersCountProvider = FutureProvider<int>((ref) async {
  final repo = OrderRepository();
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  try {
    final results = await repo.getAllOrders(pageSize: 100);
    final today = results.orders.where((o) =>
        o.createdAt != null && o.createdAt!.isAfter(startOfDay));
    return today.length;
  } catch (_) {
    return 0;
  }
});

final pendingPaymentsCountProvider = FutureProvider<int>((ref) async {
  try {
    final results = await ref.read(pendingPaymentsTotalProvider.future);
    return results;
  } catch (_) {
    return 0;
  }
});

final pendingPaymentsTotalProvider = FutureProvider<int>((ref) async {
  try {
    final snapshot = await Future.value(0);
    return snapshot;
  } catch (_) {
    return 0;
  }
});

final lowStockCountProvider = FutureProvider<int>((ref) async {
  return 0;
});

final openDisputesCountProvider = FutureProvider<int>((ref) async {
  return 0;
});

final recentOrdersProvider = FutureProvider<List<OrderModel>>((ref) async {
  final repo = OrderRepository();
  try {
    return await repo.getRecentOrders(limit: 5);
  } catch (_) {
    return [];
  }
});

final dashboardStatsProvider = FutureProvider<DashboardStats>((ref) async {
  final repo = OrderRepository();
  final now = DateTime.now();
  final startOfDay = DateTime(now.year, now.month, now.day);
  final startOfWeek = startOfDay.subtract(Duration(days: now.weekday - 1));
  final startOfMonth = DateTime(now.year, now.month, 1);

  try {
    final allResults = await repo.getAllOrders(pageSize: 200);
    final orders = allResults.orders;

    final todaysOrders = orders.where((o) =>
        o.createdAt != null && o.createdAt!.isAfter(startOfDay));
    final weekOrders = orders.where((o) =>
        o.createdAt != null && o.createdAt!.isAfter(startOfWeek));
    final monthOrders = orders.where((o) =>
        o.createdAt != null && o.createdAt!.isAfter(startOfMonth));

    return DashboardStats(
      todaysOrdersCount: todaysOrders.length,
      pendingPaymentsCount: orders
          .where((o) => o.status == 'pending')
          .length,
      pendingPaymentsAmount: orders
          .where((o) => o.status == 'pending')
          .fold(0.0, (sum, o) => sum + o.totalAmount),
      lowStockCount: 0,
      openDisputesCount: 0,
      todaysRevenue: todaysOrders
          .where((o) => o.status == 'completed' || o.status == 'delivered')
          .fold(0.0, (sum, o) => sum + o.totalAmount),
      weekRevenue: weekOrders
          .where((o) => o.status == 'completed' || o.status == 'delivered')
          .fold(0.0, (sum, o) => sum + o.totalAmount),
      monthRevenue: monthOrders
          .where((o) => o.status == 'completed' || o.status == 'delivered')
          .fold(0.0, (sum, o) => sum + o.totalAmount),
    );
  } catch (_) {
    return const DashboardStats(
      todaysOrdersCount: 0,
      pendingPaymentsCount: 0,
      pendingPaymentsAmount: 0,
      lowStockCount: 0,
      openDisputesCount: 0,
      todaysRevenue: 0,
      weekRevenue: 0,
      monthRevenue: 0,
    );
  }
});
