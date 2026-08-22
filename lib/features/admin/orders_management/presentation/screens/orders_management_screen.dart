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
import 'package:eyewear_shop/features/admin/orders_management/presentation/providers/orders_management_providers.dart';
import 'package:eyewear_shop/data/models/order_model.dart';

class OrdersManagementScreen extends ConsumerStatefulWidget {
  const OrdersManagementScreen({super.key});

  @override
  ConsumerState<OrdersManagementScreen> createState() =>
      _OrdersManagementScreenState();
}

class _OrdersManagementScreenState
    extends ConsumerState<OrdersManagementScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  static const _tabs = [
    '',
    'pending',
    'completed',
    'return_requested',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabs.length, vsync: this);
    _tabController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final currentStatus =
        _tabController.index == 0 ? null : _tabs[_tabController.index];
    final ordersAsync = ref.watch(
      adminOrdersProvider(OrdersFilter(status: currentStatus)),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).manageOrders,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.titleSmall(context),
          tabs: [
            Tab(text: AppLocalizations.of(context).orders),
            Tab(text: AppLocalizations.of(context).pending),
            Tab(text: AppLocalizations.of(context).completed),
            Tab(text: AppLocalizations.of(context).returnRequested),
          ],
        ),
      ),
      body: ordersAsync.when(
        loading: () => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: 5,
          itemBuilder: (_, __) => const ShimmerListTile(),
        ),
        error: (e, _) => Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 48, color: AppColors.error),
              const SizedBox(height: 16),
              Text(AppLocalizations.of(context).genericError),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.invalidate(adminOrdersProvider),
                child: Text(AppLocalizations.of(context).retry),
              ),
            ],
          ),
        ),
        data: (results) {
          if (results.orders.isEmpty) {
            return EmptyState(
              icon: Icons.receipt_long_outlined,
              title: AppLocalizations.of(context).noOrders,
              subtitle: AppLocalizations.of(context).noOrdersSubtitle,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(adminOrdersProvider);
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: results.orders.length,
              itemBuilder: (context, index) {
                final order = results.orders[index];
                return _AdminOrderCard(order: order);
              },
            ),
          );
        },
      ),
    );
  }
}

class _AdminOrderCard extends StatelessWidget {
  const _AdminOrderCard({required this.order});

  final OrderModel order;

  @override
  Widget build(BuildContext context) {
    final createdAt = order.createdAt;
    final dateStr =
        createdAt != null ? DateFormat('MMM d, yyyy').format(createdAt) : '';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    '#${order.id.substring(0, 8).toUpperCase()}',
                    style: AppTextStyles.labelMedium(context).copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                OrderStatusBadge(status: order.status),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.person_outline,
                    size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    order.customerName,
                    style: AppTextStyles.titleMedium(context),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                Icon(Icons.shopping_bag_outlined,
                    size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 6),
                Text(
                  '${order.items.length} items',
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
                const Spacer(),
                Icon(Icons.calendar_today_outlined,
                    size: 14, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Text(
                  dateStr,
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'PKR ${order.totalAmount.toStringAsFixed(0)}',
                  style: AppTextStyles.titleLarge(context).copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                ..._buildActionButtons(context),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildActionButtons(BuildContext context) {
    final buttons = <Widget>[];

    switch (order.status.toLowerCase()) {
      case 'pending':
        buttons.addAll([
          _ActionChip(
            label: AppLocalizations.of(context).yes,
            color: AppColors.success,
            onTap: () => _updateStatus(context, 'confirmed'),
          ),
          const SizedBox(width: 8),
          _ActionChip(
            label: AppLocalizations.of(context).no,
            color: AppColors.error,
            onTap: () => _updateStatus(context, 'cancelled'),
          ),
        ]);
        break;
      case 'confirmed':
        buttons.add(_ActionChip(
          label: AppLocalizations.of(context).accept,
          color: AppColors.primary,
          onTap: () => _updateStatus(context, 'processing'),
        ));
        break;
      case 'processing':
        buttons.add(_ActionChip(
          label: AppLocalizations.of(context).shipped,
          color: AppColors.info,
          onTap: () => _updateStatus(context, 'shipped'),
        ));
        break;
      case 'completed':
      case 'delivered':
        buttons.add(_ActionChip(
          label: AppLocalizations.of(context).printReceipt,
          color: AppColors.primary,
          onTap: () => context.push('/admin/printing'),
        ));
        break;
      case 'return_requested':
        buttons.addAll([
          _ActionChip(
            label: AppLocalizations.of(context).resolveDispute,
            color: AppColors.success,
            onTap: () => _updateStatus(context, 'returned'),
          ),
          const SizedBox(width: 8),
          _ActionChip(
            label: AppLocalizations.of(context).published,
            color: AppColors.info,
            onTap: () => _updateStatus(context, 'completed'),
          ),
        ]);
        break;
    }

    return buttons;
  }

  void _updateStatus(BuildContext context, String status) {
    showDialog(
      context: context,
      builder: (ctx) {
        final noteController = TextEditingController();
        return AlertDialog(
          title: Text(AppLocalizations.of(context).orderStatus),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '${AppLocalizations.of(context).orderStatus}: $status',
                style: AppTextStyles.bodyMedium(context),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: noteController,
                decoration: InputDecoration(
                  hintText: 'Add notes...',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                maxLines: 2,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(AppLocalizations.of(context).cancel),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(ctx);
                _performStatusUpdate(context, status, noteController.text);
              },
              child: Text(AppLocalizations.of(context).confirm),
            ),
          ],
        );
      },
    );
  }

  void _performStatusUpdate(
      BuildContext context, String status, String note) {
    final container = ProviderScope.containerOf(context);
    container.read(
      updateOrderStatusProvider({
        'orderId': order.id,
        'status': status,
        if (note.isNotEmpty) 'note': note,
      }).future,
    ).then((_) {
      container.invalidate(adminOrdersProvider);
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              AppLocalizations.of(context).success,
            ),
          ),
        );
      }
    });
  }
}

class _ActionChip extends StatelessWidget {
  const _ActionChip({
    required this.label,
    required this.color,
    required this.onTap,
  });

  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: color,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
