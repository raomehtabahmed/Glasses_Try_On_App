import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/empty_state.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/payments/presentation/providers/payment_providers.dart';
import 'package:eyewear_shop/data/models/payment_model.dart';

class PaymentsScreen extends ConsumerStatefulWidget {
  const PaymentsScreen({super.key});

  @override
  ConsumerState<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends ConsumerState<PaymentsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pendingAsync = ref.watch(pendingPaymentsProvider);
    final completedAsync = ref.watch(completedPaymentsProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).managePayments,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        bottom: TabBar(
          controller: _tabController,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          indicatorColor: AppColors.primary,
          labelStyle: AppTextStyles.titleSmall(context),
          tabs: [
            Tab(text: AppLocalizations.of(context).pending),
            Tab(text: AppLocalizations.of(context).completed),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _PendingTab(paymentsAsync: pendingAsync),
          _CompletedTab(paymentsAsync: completedAsync),
        ],
      ),
    );
  }
}

class _PendingTab extends ConsumerWidget {
  const _PendingTab({required this.paymentsAsync});

  final AsyncValue<List<PaymentModel>> paymentsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return paymentsAsync.when(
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
              onPressed: () => ref.invalidate(pendingPaymentsProvider),
              child: Text(AppLocalizations.of(context).retry),
            ),
          ],
        ),
      ),
      data: (payments) {
        if (payments.isEmpty) {
          return EmptyState(
            icon: Icons.payment_outlined,
            title: AppLocalizations.of(context).noPayments,
            subtitle: 'No payment records found',
          );
        }
        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(pendingPaymentsProvider),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: payments.length,
            itemBuilder: (context, index) {
              final payment = payments[index];
              return _PendingPaymentCard(payment: payment);
            },
          ),
        );
      },
    );
  }
}

class _PendingPaymentCard extends ConsumerWidget {
  const _PendingPaymentCard({required this.payment});

  final PaymentModel payment;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final createdAt = payment.createdAt;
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
                    color: AppColors.warning.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    AppLocalizations.of(context).pending,
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: AppColors.warning,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  dateStr,
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.receipt_outlined,
                    size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 6),
                Text(
                  '#${payment.orderId.substring(0, 8).toUpperCase()}',
                  style: AppTextStyles.titleMedium(context),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.payment_outlined,
                    size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 6),
                Text(
                  _methodLabel(context, payment.method),
                  style: AppTextStyles.bodyMedium(context).copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'PKR ${payment.amount.toStringAsFixed(2)}',
                  style: AppTextStyles.headlineSmall(context).copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const Spacer(),
                SizedBox(
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () => _confirmReceipt(context, ref),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.success,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      AppLocalizations.of(context).confirmPayment,
                      style: const TextStyle(
                          fontSize: 12, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String _methodLabel(BuildContext context, String method) {
    switch (method.toLowerCase()) {
      case 'cod':
        return AppLocalizations.of(context).cod;
      case 'jazzcash':
        return AppLocalizations.of(context).jazzCash;
      case 'easypaisa':
        return AppLocalizations.of(context).easyPaisa;
      case 'card':
        return AppLocalizations.of(context).creditCard;
      case 'bank_transfer':
        return AppLocalizations.of(context).bankTransfer;
      default:
        return method;
    }
  }

  void _confirmReceipt(BuildContext context, WidgetRef ref) {
    final noteController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(AppLocalizations.of(context).confirmPayment),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${AppLocalizations.of(context).total}: PKR ${payment.amount.toStringAsFixed(2)}',
              style: AppTextStyles.bodyLarge(context),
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
              ref.read(
                confirmPaymentProvider({
                  'paymentId': payment.id,
                  'adminId': 'admin',
                  if (noteController.text.isNotEmpty)
                    'note': noteController.text,
                }).future,
              ).then((_) {
                ref.invalidate(pendingPaymentsProvider);
                ref.invalidate(completedPaymentsProvider);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        AppLocalizations.of(context).paymentConfirmed,
                      ),
                    ),
                  );
                }
              });
            },
            child: Text(AppLocalizations.of(context).confirm),
          ),
        ],
      ),
    );
  }
}

class _CompletedTab extends ConsumerWidget {
  const _CompletedTab({required this.paymentsAsync});

  final AsyncValue<List<PaymentModel>> paymentsAsync;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return paymentsAsync.when(
      loading: () => ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: 5,
        itemBuilder: (_, __) => const ShimmerListTile(),
      ),
      error: (e, _) => Center(
        child: Text(AppLocalizations.of(context).genericError),
      ),
      data: (payments) {
        if (payments.isEmpty) {
          return EmptyState(
            icon: Icons.check_circle_outline,
            title: AppLocalizations.of(context).noPayments,
            subtitle: 'No payment records found',
          );
        }
        final totalCollected = payments.fold(0.0, (sum, p) => sum + p.amount);
        return Column(
          children: [
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: AppColors.success.withOpacity(0.2),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_wallet_outlined,
                      color: AppColors.success, size: 28),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppLocalizations.of(context).totalCompleted,
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Text(
                        'PKR ${totalCollected.toStringAsFixed(2)}',
                        style: AppTextStyles.headlineSmall(context).copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async =>
                    ref.invalidate(completedPaymentsProvider),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: payments.length,
                  itemBuilder: (context, index) {
                    final payment = payments[index];
                    final createdAt = payment.createdAt;
                    final dateStr = createdAt != null
                        ? DateFormat('MMM d, yyyy').format(createdAt)
                        : '';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        leading: CircleAvatar(
                          backgroundColor:
                              AppColors.success.withOpacity(0.1),
                          child: const Icon(Icons.check,
                              color: AppColors.success, size: 18),
                        ),
                        title: Text(
                          '#${payment.orderId.substring(0, 8).toUpperCase()}',
                          style: AppTextStyles.titleMedium(context),
                        ),
                        subtitle: Text(
                          '$dateStr · ${payment.method.toUpperCase()}',
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: Colors.grey.shade500,
                          ),
                        ),
                        trailing: Text(
                          'PKR ${payment.amount.toStringAsFixed(0)}',
                          style: AppTextStyles.titleMedium(context)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
