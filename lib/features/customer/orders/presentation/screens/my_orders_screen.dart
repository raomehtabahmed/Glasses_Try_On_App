import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/empty_state.dart';
import 'package:eyewear_shop/core/widgets/order_status_badge.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import '../providers/order_providers.dart';

class MyOrdersScreen extends ConsumerStatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  ConsumerState<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends ConsumerState<MyOrdersScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.myOrders,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
      ),
      body: Column(
        children: [
          TabBar(
            controller: _tabController,
            labelColor: AppColors.primary,
            unselectedLabelColor: Colors.grey.shade600,
            indicatorColor: AppColors.primary,
            indicatorWeight: 3,
            labelStyle: AppTextStyles.titleMedium(context),
            tabs: [
              Tab(text: AppLocalizations.of(context)!.active),
              Tab(text: AppLocalizations.of(context)!.completed),
              Tab(text: AppLocalizations.of(context)!.returns),
            ],
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: const [
                _OrdersList(statusFilter: 'active'),
                _OrdersList(statusFilter: 'completed'),
                _OrdersList(statusFilter: 'returns'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OrdersList extends ConsumerWidget {
  const _OrdersList({required this.statusFilter});

  final String statusFilter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(myOrdersProvider(const OrdersFilter()));

    return ordersAsync.when(
      data: (results) {
        final filtered = results.orders.where((order) {
          switch (statusFilter) {
            case 'active':
              return !['delivered', 'cancelled', 'returned']
                  .contains(order.status);
            case 'completed':
              return order.status == 'delivered';
            case 'returns':
              return order.status == 'returned' ||
                  order.status == 'return_requested';
            default:
              return true;
          }
        }).toList();

        if (filtered.isEmpty) {
          return EmptyState(
            icon: statusFilter == 'active'
                ? Icons.receipt_long_outlined
                : statusFilter == 'completed'
                    ? Icons.check_circle_outline
                    : Icons.assignment_return_outlined,
            title: AppLocalizations.of(context)!.noOrders,
            subtitle: AppLocalizations.of(context)!.noOrdersSubtitle,
            actionLabel: statusFilter == 'active' ? AppLocalizations.of(context)!.startShopping : null,
            onAction: statusFilter == 'active' ? () => context.go('/shop') : null,
          );
        }

        return RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(myOrdersProvider);
          },
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            itemCount: filtered.length,
            itemBuilder: (context, index) {
              final order = filtered[index];
              return _OrderCard(order: order);
            },
          ),
        );
      },
      loading: () => ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: 5,
        itemBuilder: (_, __) => const ShimmerListTile(),
      ),
      error: (e, _) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 48, color: AppColors.error),
            const SizedBox(height: 12),
            Text(
              AppLocalizations.of(context)!.error,
              style: AppTextStyles.titleMedium(context),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => ref.invalidate(myOrdersProvider),
              child: Text(AppLocalizations.of(context)!.retry),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  const _OrderCard({required this.order});

  final dynamic order;

  @override
  Widget build(BuildContext context) {
    final itemsCount = order.items.length;
    final date = order.createdAt != null
        ? DateFormat('MMM d, yyyy').format(order.createdAt!)
        : '';

    return GestureDetector(
      onTap: () => context.push('/order-detail/${order.id}'),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surface,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '#${order.id.substring(0, order.id.length > 8 ? 8 : order.id.length)}',
                  style: AppTextStyles.titleMedium(context),
                ),
                OrderStatusBadge(status: order.status),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              date,
              style: AppTextStyles.bodySmall(context).copyWith(
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                ...order.items.take(3).map(
                      (item) => Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Center(
                          child: Text(
                            item.productName.substring(0, 1),
                            style: AppTextStyles.titleMedium(context),
                          ),
                        ),
                      ),
                    ),
                if (itemsCount > 3)
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        '+${itemsCount - 3}',
                        style: AppTextStyles.labelMedium(context).copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                const Spacer(),
                Text(
                  'PKR ${order.totalAmount.toStringAsFixed(0)}',
                  style: AppTextStyles.titleLarge(context).copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$itemsCount item${itemsCount > 1 ? 's' : ''}',
              style: AppTextStyles.bodySmall(context).copyWith(
                color: Colors.grey.shade500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
