import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/dashboard/presentation/providers/admin_dashboard_providers.dart';

class AdminDashboardScreen extends ConsumerStatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  ConsumerState<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends ConsumerState<AdminDashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(dashboardStatsProvider);
    final recentOrdersAsync = ref.watch(recentOrdersProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).adminDashboard,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => context.push('/admin/notifications'),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.invalidate(dashboardStatsProvider);
          ref.invalidate(recentOrdersProvider);
        },
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildStatsCards(context, statsAsync),
            const SizedBox(height: 24),
            _buildQuickActions(context),
            const SizedBox(height: 24),
            _buildRecentOrdersSection(context, recentOrdersAsync),
            const SizedBox(height: 24),
            _buildRecentDisputesSection(context),
          ],
        ),
      ),
    );
  }

  Widget _buildStatsCards(BuildContext context, AsyncValue<dynamic> statsAsync) {
    return statsAsync.when(
      loading: () => GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: List.generate(4, (_) => Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(width: 80, height: 12, color: Colors.grey[300]),
                const SizedBox(height: 8),
                Container(width: 120, height: 24, color: Colors.grey[300]),
              ],
            ),
          ),
        )),
      ),
      error: (e, _) => Center(
        child: Text(AppLocalizations.of(context).genericError),
      ),
      data: (stats) => GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        children: [
          _StatCard(
            title: 'Total Revenue',
            value: 'PKR ${stats.totalRevenue.toStringAsFixed(0)}',
            icon: Icons.attach_money,
            color: AppColors.success,
          ),
          _StatCard(
            title: AppLocalizations.of(context).orders,
            value: stats.totalOrders.toString(),
            icon: Icons.receipt_long_outlined,
            color: AppColors.primary,
          ),
          _StatCard(
            title: 'Products',
            value: stats.totalProducts.toString(),
            icon: Icons.inventory_2_outlined,
            color: AppColors.info,
          ),
          _StatCard(
            title: 'Customers',
            value: stats.totalCustomers.toString(),
            icon: Icons.people_outline,
            color: AppColors.warning,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Quick Actions',
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 16),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 4,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _QuickAction(
                  icon: Icons.add_shopping_cart_outlined,
                  label: AppLocalizations.of(context).addProduct,
                  onTap: () => context.push('/admin/inventory/add'),
                ),
                _QuickAction(
                  icon: Icons.print,
                  label: AppLocalizations.of(context).printing,
                  onTap: () => context.push('/admin/printing'),
                ),
                _QuickAction(
                  icon: Icons.payment,
                  label: AppLocalizations.of(context).payments,
                  onTap: () => context.push('/admin/payments'),
                ),
                _QuickAction(
                  icon: Icons.gavel_outlined,
                  label: AppLocalizations.of(context).disputes,
                  onTap: () => context.push('/admin/disputes'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentOrdersSection(
    BuildContext context,
    AsyncValue<dynamic> ordersAsync,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  AppLocalizations.of(context).recentOrders,
                  style: AppTextStyles.titleLarge(context),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => context.push('/admin/orders'),
                  child: Text(
                    AppLocalizations.of(context).viewAll,
                    style: AppTextStyles.titleSmall(context).copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ordersAsync.when(
              loading: () => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 3,
                itemBuilder: (_, __) => const ShimmerListTile(),
              ),
              error: (e, _) => Center(
                child: Text(AppLocalizations.of(context).genericError),
              ),
              data: (orders) {
                if (orders.isEmpty) {
                  return Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Text(
                        AppLocalizations.of(context).noOrders,
                        style: AppTextStyles.bodyMedium(context).copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: orders.map((order) {
                    return _RecentOrderTile(order: order);
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentDisputesSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  AppLocalizations.of(context).disputes,
                  style: AppTextStyles.titleLarge(context),
                ),
                const Spacer(),
                TextButton(
                  onPressed: () => context.push('/admin/disputes'),
                  child: Text(
                    AppLocalizations.of(context).viewAll,
                    style: AppTextStyles.titleSmall(context).copyWith(
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.check_circle_outline,
                      size: 48,
                      color: AppColors.success,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No pending disputes',
                      style: AppTextStyles.bodyMedium(context).copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  final String title;
  final String value;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 22, color: color),
          ),
          const Spacer(),
          Text(
            value,
            style: AppTextStyles.headlineSmall(context).copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            title,
            style: AppTextStyles.bodySmall(context).copyWith(
              color: Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickAction extends StatelessWidget {
  const _QuickAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.primary.withOpacity(0.1),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              label,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _RecentOrderTile extends StatelessWidget {
  const _RecentOrderTile({required this.order});

  final dynamic order;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            '#${order.id.substring(0, 4).toUpperCase()}',
            style: AppTextStyles.labelSmall(context).copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
      title: Text(
        order.customerName,
        style: AppTextStyles.titleSmall(context),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        'PKR ${order.totalAmount.toStringAsFixed(0)}',
        style: AppTextStyles.bodySmall(context).copyWith(
          color: Colors.grey.shade500,
        ),
      ),
      trailing: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(
          color: _getStatusColor(order.status).withOpacity(0.1),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          order.status,
          style: AppTextStyles.labelSmall(context).copyWith(
            color: _getStatusColor(order.status),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return AppColors.warning;
      case 'confirmed':
      case 'processing':
        return AppColors.info;
      case 'shipped':
      case 'delivered':
        return AppColors.success;
      case 'cancelled':
        return AppColors.error;
      default:
        return Colors.grey;
    }
  }
}
