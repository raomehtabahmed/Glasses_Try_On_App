import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_dropdown.dart';
import 'package:eyewear_shop/core/widgets/order_status_badge.dart';
import 'package:eyewear_shop/core/widgets/shimmer_loader.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/admin/orders_management/presentation/providers/orders_management_providers.dart';

class AdminOrderDetailScreen extends ConsumerStatefulWidget {
  const AdminOrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<AdminOrderDetailScreen> createState() =>
      _AdminOrderDetailScreenState();
}

class _AdminOrderDetailScreenState
    extends ConsumerState<AdminOrderDetailScreen> {
  String? _newStatus;
  final _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final orderAsync = ref.watch(
      orderDetailForAdminProvider(widget.orderId),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).orderDetails,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        actions: [
          TextButton.icon(
            onPressed: () => context.push('/admin/printing'),
            icon: const Icon(Icons.print_outlined, size: 18),
            label: Text(AppLocalizations.of(context).printReceipt),
          ),
        ],
      ),
      body: orderAsync.when(
        loading: () => ListView(
          padding: const EdgeInsets.all(16),
          children: List.generate(4, (_) => const ShimmerListTile()),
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
                onPressed: () =>
                    ref.invalidate(orderDetailForAdminProvider(widget.orderId)),
                child: Text(AppLocalizations.of(context).retry),
              ),
            ],
          ),
        ),
        data: (order) {
          final createdAt = order.createdAt;
          final dateStr = createdAt != null
              ? DateFormat('MMM d, yyyy · h:mm a').format(createdAt)
              : '';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildOrderHeader(context, order, dateStr),
                const SizedBox(height: 20),
                _buildStatusUpdateSection(context, order),
                const SizedBox(height: 20),
                _buildItemsSection(context, order),
                const SizedBox(height: 20),
                _buildPrescriptionSection(context, order),
                const SizedBox(height: 20),
                _buildShippingSection(context, order),
                const SizedBox(height: 20),
                _buildPaymentSection(context, order),
                const SizedBox(height: 20),
                _buildNotesSection(context),
                const SizedBox(height: 20),
                _buildActionButtons(context),
                const SizedBox(height: 40),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildOrderHeader(BuildContext context, order, String dateStr) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '#${order.id.substring(0, 8).toUpperCase()}',
                    style: AppTextStyles.titleMedium(context).copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Spacer(),
                OrderStatusBadge(status: order.status),
              ],
            ),
            const SizedBox(height: 14),
            _InfoRow(
              icon: Icons.person_outline,
              label: AppLocalizations.of(context).fullName,
              value: order.customerName,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.calendar_today_outlined,
              label: AppLocalizations.of(context).orderDate,
              value: dateStr,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.attach_money,
              label: AppLocalizations.of(context).total,
              value: 'PKR ${order.totalAmount.toStringAsFixed(2)}',
              valueStyle: AppTextStyles.titleLarge(context).copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusUpdateSection(BuildContext context, order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).orderStatus,
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            CustomDropdown<String>(
              value: _newStatus,
              hint: AppLocalizations.of(context).filter,
              items: [
                DropdownMenuItem(
                    value: 'pending',
                    child: Text(AppLocalizations.of(context).pending)),
                DropdownMenuItem(
                    value: 'confirmed',
                    child: const Text('Confirmed')),
                DropdownMenuItem(
                    value: 'processing',
                    child: const Text('Processing')),
                DropdownMenuItem(
                    value: 'shipped',
                    child: Text(AppLocalizations.of(context).shipped)),
                DropdownMenuItem(
                    value: 'completed',
                    child: Text(AppLocalizations.of(context).delivered)),
                DropdownMenuItem(
                    value: 'cancelled',
                    child: Text(AppLocalizations.of(context).cancelled)),
              ],
              onChanged: (v) => setState(() => _newStatus = v),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _newStatus == null
                    ? null
                    : () => _updateOrderStatus(context, order),
                icon: const Icon(Icons.save_outlined, size: 18),
                label: Text(AppLocalizations.of(context).save),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsSection(BuildContext context, order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${AppLocalizations.of(context).orderItems} (${order.items.length})',
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            ...order.items.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.image_outlined,
                          color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.productName,
                            style: AppTextStyles.titleMedium(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (item.lensOptionName != null) ...[
                            const SizedBox(height: 2),
                            Text(
                              item.lensOptionName!,
                              style: AppTextStyles.bodySmall(context).copyWith(
                                color: Colors.grey.shade500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'x${item.qty}',
                          style: AppTextStyles.bodySmall(context).copyWith(
                            color: Colors.grey.shade500,
                          ),
                        ),
                        Text(
                          'PKR ${item.price.toStringAsFixed(0)}',
                          style: AppTextStyles.titleMedium(context)
                              .copyWith(fontWeight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  AppLocalizations.of(context).total,
                  style: AppTextStyles.titleLarge(context),
                ),
                Text(
                  'PKR ${order.totalAmount.toStringAsFixed(2)}',
                  style: AppTextStyles.titleLarge(context).copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrescriptionSection(BuildContext context, order) {
    final rx = order.prescription;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).prescriptionDetails,
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            if (rx.type == 'image' && rx.fileUrl != null)
              Container(
                width: double.infinity,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Image.network(
                  rx.fileUrl!,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Center(child: Icon(Icons.image, size: 48)),
                ),
              )
            else ...[
              if (rx.sphereRight != null || rx.sphereLeft != null) ...[
                _PrescriptionRow(
                  label: AppLocalizations.of(context).rightEye,
                  sph: rx.sphereRight?.toStringAsFixed(2) ?? '-',
                  cyl: rx.cylinderRight?.toStringAsFixed(2) ?? '-',
                  axis: rx.axisRight?.toString() ?? '-',
                ),
                const SizedBox(height: 8),
                _PrescriptionRow(
                  label: AppLocalizations.of(context).leftEye,
                  sph: rx.sphereLeft?.toStringAsFixed(2) ?? '-',
                  cyl: rx.cylinderLeft?.toStringAsFixed(2) ?? '-',
                  axis: rx.axisLeft?.toString() ?? '-',
                ),
              ],
              if (rx.pd != null) ...[
                const SizedBox(height: 8),
                _InfoRow(
                  icon: Icons.straighten,
                  label: AppLocalizations.of(context).pd,
                  value: '${rx.pd} mm',
                ),
              ],
            ],
            if (rx.notes != null && rx.notes!.isNotEmpty) ...[
              const SizedBox(height: 8),
              _InfoRow(
                icon: Icons.notes_outlined,
                label: AppLocalizations.of(context).prescriptionNotes,
                value: rx.notes!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildShippingSection(BuildContext context, order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).shippingAddress,
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            _InfoRow(
              icon: Icons.location_on_outlined,
              label: '',
              value: order.shippingAddress,
            ),
            if (order.trackingNumber != null) ...[
              const SizedBox(height: 8),
              _InfoRow(
                icon: Icons.local_shipping_outlined,
                label: AppLocalizations.of(context).trackingNumber,
                value: order.trackingNumber!,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentSection(BuildContext context, order) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppLocalizations.of(context).paymentMethod,
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            _InfoRow(
              icon: Icons.payment_outlined,
              label: AppLocalizations.of(context).paymentStatus,
              value: order.status,
            ),
            const SizedBox(height: 8),
            _InfoRow(
              icon: Icons.attach_money,
              label: AppLocalizations.of(context).total,
              value: 'PKR ${order.totalAmount.toStringAsFixed(2)}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNotesSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Notes',
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _notesController,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: 'Add notes...',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: OutlinedButton.icon(
            onPressed: () => _contactCustomer(context),
            icon: const Icon(Icons.phone_outlined, size: 18),
            label: Text(AppLocalizations.of(context).phoneNumber),
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.primary,
              side: const BorderSide(color: AppColors.primary),
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: ElevatedButton.icon(
            onPressed: () => context.push('/admin/printing'),
            icon: const Icon(Icons.print_outlined, size: 18),
            label: Text(AppLocalizations.of(context).printReceipt),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }

  void _updateOrderStatus(BuildContext context, order) {
    if (_newStatus == null) return;

    final container = ProviderScope.containerOf(context);
    container.read(
      updateOrderStatusProvider({
        'orderId': order.id,
        'status': _newStatus!,
        if (_notesController.text.isNotEmpty)
          'note': _notesController.text,
      }).future,
    ).then((_) {
      container.invalidate(orderDetailForAdminProvider(widget.orderId));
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

  void _contactCustomer(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Coming Soon'),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueStyle,
  });

  final IconData icon;
  final String label;
  final String value;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 16, color: Colors.grey.shade500),
        const SizedBox(width: 8),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (label.isNotEmpty)
                Text(
                  label,
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              Text(
                value,
                style: valueStyle ?? AppTextStyles.bodyMedium(context),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrescriptionRow extends StatelessWidget {
  const _PrescriptionRow({
    required this.label,
    required this.sph,
    required this.cyl,
    required this.axis,
  });

  final String label;
  final String sph;
  final String cyl;
  final String axis;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(label,
              style: AppTextStyles.titleSmall(context)),
        ),
        _RxCValue(label: 'SPH', value: sph),
        const SizedBox(width: 12),
        _RxCValue(label: 'CYL', value: cyl),
        const SizedBox(width: 12),
        _RxCValue(label: 'AX', value: axis),
      ],
    );
  }
}

class _RxCValue extends StatelessWidget {
  const _RxCValue({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(label,
            style: AppTextStyles.labelSmall(context).copyWith(
              color: Colors.grey.shade500,
            )),
        Text(value, style: AppTextStyles.titleSmall(context)),
      ],
    );
  }
}
