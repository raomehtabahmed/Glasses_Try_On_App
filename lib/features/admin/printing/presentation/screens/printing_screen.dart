import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/data/models/order_model.dart';
import 'package:eyewear_shop/features/admin/orders_management/presentation/providers/orders_management_providers.dart';

class PrintingScreen extends ConsumerStatefulWidget {
  const PrintingScreen({super.key});

  @override
  ConsumerState<PrintingScreen> createState() => _PrintingScreenState();
}

class _PrintingScreenState extends ConsumerState<PrintingScreen> {
  String _selectedTemplate = 'receipt';
  String _selectedPrinter = '';

  final _templates = [
    {
      'id': 'receipt',
      'name': 'Receipt',
      'icon': Icons.receipt_outlined,
      'description': 'Standard A5 thermal receipt',
    },
    {
      'id': 'invoice',
      'name': 'Invoice',
      'icon': Icons.description_outlined,
      'description': 'Full A4 invoice with details',
    },
    {
      'id': 'delivery',
      'name': 'Delivery Slip',
      'icon': Icons.local_shipping_outlined,
      'description': 'Compact delivery label',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final recentOrdersAsync = ref.watch(
      adminOrdersProvider(const OrdersFilter()),
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).printing,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: _showPrinterSettings,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildPrinterStatusSection(context),
          const SizedBox(height: 24),
          _buildTemplateSection(context),
          const SizedBox(height: 24),
          _buildRecentOrdersSection(context, recentOrdersAsync),
        ],
      ),
    );
  }

  Widget _buildPrinterStatusSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.print, size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  'Printer Status',
                  style: AppTextStyles.titleLarge(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            _buildPrinterCard(
              context,
              name: 'EPSON TM-T20III',
              status: 'Connected',
              isConnected: true,
              isSelected: _selectedPrinter == 'epson',
              onTap: () => setState(() => _selectedPrinter = 'epson'),
            ),
            const SizedBox(height: 8),
            _buildPrinterCard(
              context,
              name: 'HP LaserJet Pro',
              status: 'Disconnected',
              isConnected: false,
              isSelected: _selectedPrinter == 'hp',
              onTap: () => setState(() => _selectedPrinter = 'hp'),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: _scanPrinters,
                icon: const Icon(Icons.wifi_find, size: 18),
                label: Text(
                  AppLocalizations.of(context).search,
                  style: AppTextStyles.titleSmall(context),
                ),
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
          ],
        ),
      ),
    );
  }

  Widget _buildPrinterCard(
    BuildContext context, {
    required String name,
    required String status,
    required bool isConnected,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.05)
              : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected
                ? AppColors.primary.withOpacity(0.3)
                : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.print,
              size: 32,
              color: isConnected ? AppColors.primary : Colors.grey,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: AppTextStyles.titleMedium(context)),
                  Row(
                    children: [
                      Container(
                        width: 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isConnected ? AppColors.success : Colors.grey,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        status,
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: isConnected
                              ? AppColors.success
                              : Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: AppColors.primary),
          ],
        ),
      ),
    );
  }

  Widget _buildTemplateSection(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.description_outlined,
                    size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  AppLocalizations.of(context).printReceipt,
                  style: AppTextStyles.titleLarge(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...(_templates.map((template) {
              final id = template['id'] as String;
              final name = template['name'] as String;
              final icon = template['icon'] as IconData;
              final description = template['description'] as String;
              final isSelected = _selectedTemplate == id;

              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: GestureDetector(
                  onTap: () => setState(() => _selectedTemplate = id),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? AppColors.primary.withOpacity(0.05)
                          : Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: isSelected
                            ? AppColors.primary
                            : Colors.grey.shade200,
                        width: isSelected ? 2 : 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(icon,
                            size: 28,
                            color: isSelected
                                ? AppColors.primary
                                : Colors.grey.shade600),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: AppTextStyles.titleMedium(context),
                              ),
                              Text(
                                description,
                                style: AppTextStyles.bodySmall(context).copyWith(
                                  color: Colors.grey.shade500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        if (isSelected)
                          Icon(Icons.check_circle, color: AppColors.primary),
                      ],
                    ),
                  ),
                ),
              );
            })),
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
                Icon(Icons.receipt_long_outlined,
                    size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  'Recent Orders',
                  style: AppTextStyles.titleLarge(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ordersAsync.when(
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (e, _) => Center(
                child: Text(AppLocalizations.of(context).genericError),
              ),
              data: (results) {
                if (results.orders.isEmpty) {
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
                  children: results.orders.map((order) {
                    return _buildOrderPrintTile(context, order);
                  }).toList(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOrderPrintTile(BuildContext context, OrderModel order) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.08),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              '#${order.id.substring(0, 6).toUpperCase()}',
              style: AppTextStyles.labelMedium(context).copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.customerName,
                  style: AppTextStyles.titleSmall(context),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  'PKR ${order.totalAmount.toStringAsFixed(0)}',
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.print, size: 20),
            onPressed: () => _printReceipt(order),
            color: AppColors.primary,
          ),
        ],
      ),
    );
  }

  void _printReceipt(OrderModel order) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Printing receipt for #${order.id.substring(0, 8).toUpperCase()}...',
        ),
        action: SnackBarAction(
          label: AppLocalizations.of(context).done,
          onPressed: () {},
        ),
      ),
    );
  }

  void _scanPrinters() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Scanning for printers...'),
      ),
    );
  }

  void _showPrinterSettings() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Printer Settings',
              style: AppTextStyles.titleLarge(context),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.wifi),
              title: const Text('WiFi Setup'),
              subtitle: const Text('Configure WiFi printer connection'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.bluetooth),
              title: const Text('Bluetooth Setup'),
              subtitle: const Text('Configure Bluetooth printer connection'),
              onTap: () => Navigator.pop(context),
            ),
            ListTile(
              leading: const Icon(Icons.usb),
              title: const Text('USB Setup'),
              subtitle: const Text('Configure USB printer connection'),
              onTap: () => Navigator.pop(context),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: Text(AppLocalizations.of(context).cancel),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
