import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/primary_button.dart';
import 'package:eyewear_shop/core/widgets/secondary_button.dart';
import 'package:eyewear_shop/core/widgets/order_status_badge.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import '../providers/order_providers.dart';

class OrderDetailScreen extends ConsumerWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final orderAsync = ref.watch(orderDetailProvider(orderId));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.orderDetails,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: true,
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_rounded, size: 20),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: orderAsync.when(
        data: (order) {
          final date = order.createdAt != null
              ? DateFormat('MMM d, yyyy • h:mm a').format(order.createdAt!)
              : '';
          final estimatedDelivery = order.createdAt != null
              ? order.createdAt!.add(const Duration(days: 5))
              : DateTime.now().add(const Duration(days: 5));
          final isCompleted = order.status == 'delivered';
          final isActive = !['delivered', 'cancelled', 'returned']
              .contains(order.status);

          return ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            children: [
              _OrderHeader(
                orderId: order.id,
                date: date,
                status: order.status,
              ),
              const SizedBox(height: 20),

              _StatusTimeline(
                currentStatus: order.status,
                createdAt: order.createdAt,
              ),
              const SizedBox(height: 20),

              _DetailSection(
                title: AppLocalizations.of(context)!.orderItems,
                child: Column(
                  children: order.items.map(
                    (item) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                item.productName.substring(0, 1),
                                style: AppTextStyles.titleLarge(context),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item.productName,
                                  style: AppTextStyles.titleMedium(context),
                                ),
                                if (item.lensOptionName != null)
                                  Text(
                                    item.lensOptionName!,
                                    style: AppTextStyles.bodySmall(context)
                                        .copyWith(color: AppColors.primary),
                                  ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                'PKR ${item.price.toStringAsFixed(0)}',
                                style: AppTextStyles.titleMedium(context),
                              ),
                              Text(
                                'x${item.qty}',
                                style: AppTextStyles.bodySmall(context),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ).toList(),
                ),
              ),
              const SizedBox(height: 12),

              _DetailSection(
                title: AppLocalizations.of(context)!.prescriptionDetails,
                child: Text(
                  'SPH: ${order.prescription.sphereRight ?? '-'} / ${order.prescription.sphereLeft ?? '-'}',
                  style: AppTextStyles.bodyMedium(context),
                ),
              ),
              const SizedBox(height: 12),

              _DetailSection(
                title: AppLocalizations.of(context)!.shippingAddress,
                child: Text(
                  order.shippingAddress,
                  style: AppTextStyles.bodyMedium(context),
                ),
              ),
              const SizedBox(height: 12),

              _DetailSection(
                title: AppLocalizations.of(context)!.paymentMethod,
                child: Text(
                  order.paymentId,
                  style: AppTextStyles.bodyMedium(context),
                ),
              ),
              const SizedBox(height: 12),

              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  children: [
                    _PriceLine(
                      label: AppLocalizations.of(context)!.orderTotal,
                      value: 'PKR ${order.totalAmount.toStringAsFixed(0)}',
                      isBold: true,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              if (isActive)
                PrimaryButton(
                  text: AppLocalizations.of(context)!.trackOrder,
                  onPressed: () {},
                  icon: Icons.local_shipping_outlined,
                ),
              if (isCompleted) ...[
                SecondaryButton(
                  text: AppLocalizations.of(context)!.raiseDispute,
                  onPressed: () {},
                  icon: Icons.report_outlined,
                ),
              ],
              const SizedBox(height: 24),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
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
                onPressed: () => ref.invalidate(orderDetailProvider(orderId)),
                child: Text(AppLocalizations.of(context)!.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrderHeader extends StatelessWidget {
  const _OrderHeader({
    required this.orderId,
    required this.date,
    required this.status,
  });

  final String orderId;
  final String date;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '#${orderId.substring(0, orderId.length > 8 ? 8 : orderId.length)}',
                style: AppTextStyles.headlineSmall(context),
              ),
              const SizedBox(height: 4),
              Text(
                date,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
          OrderStatusBadge(status: status),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  const _StatusTimeline({
    required this.currentStatus,
    this.createdAt,
  });

  final String currentStatus;
  final DateTime? createdAt;

  static const _statuses = [
    ('Order Placed', Icons.shopping_cart_outlined, 'pending'),
    ('Confirmed', Icons.check_circle_outline, 'confirmed'),
    ('Processing', Icons.inventory_2_outlined, 'processing'),
    ('Ready to Ship', Icons.archive_outlined, 'ready_to_ship'),
    ('Shipped', Icons.local_shipping_outlined, 'shipped'),
    ('Delivered', Icons.home_outlined, 'delivered'),
  ];

  int get _currentIndex {
    final idx = _statuses.indexWhere((s) => s.$3 == currentStatus);
    return idx >= 0 ? idx : 0;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(
            AppLocalizations.of(context)!.orderStatus,
            style: AppTextStyles.titleLarge(context),
          ),
          const SizedBox(height: 16),
          ...List.generate(_statuses.length, (index) {
            final (label, icon, _) = _statuses[index];
            final isCompleted = index <= _currentIndex;
            final isCurrent = index == _currentIndex;

            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        color: isCompleted
                            ? AppColors.primary
                            : Colors.grey.shade200,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        icon,
                        size: 16,
                        color: isCompleted ? Colors.white : Colors.grey.shade500,
                      ),
                    ),
                    if (index < _statuses.length - 1)
                      Container(
                        width: 2,
                        height: 32,
                        color: index < _currentIndex
                            ? AppColors.primary
                            : Colors.grey.shade200,
                      ),
                  ],
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      label,
                      style: AppTextStyles.bodyMedium(context).copyWith(
                        fontWeight:
                            isCurrent ? FontWeight.w600 : FontWeight.normal,
                        color: isCompleted
                            ? Theme.of(context).colorScheme.onSurface
                            : Colors.grey.shade400,
                      ),
                    ),
                  ),
                ),
              ],
            );
          }),
        ],
      ),
    );
  }
}

class _DetailSection extends StatelessWidget {
  const _DetailSection({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.titleMedium(context)),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }
}

class _PriceLine extends StatelessWidget {
  const _PriceLine({
    required this.label,
    required this.value,
    this.isBold = false,
  });

  final String label;
  final String value;
  final bool isBold;

  @override
  Widget build(BuildContext context) {
    final style = isBold
        ? AppTextStyles.titleLarge(context)
        : AppTextStyles.bodyMedium(context);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: style),
        Text(value, style: style),
      ],
    );
  }
}
