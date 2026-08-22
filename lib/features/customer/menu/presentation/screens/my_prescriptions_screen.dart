import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/empty_state.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/providers/app_providers.dart';

class MyPrescriptionsScreen extends ConsumerWidget {
  const MyPrescriptionsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prescriptions = ref.watch(prescriptionsProvider);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.myPrescriptions,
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
      body: prescriptions.isEmpty
          ? EmptyState(
              icon: Icons.receipt_long_outlined,
              title: AppLocalizations.of(context)!.noPrescriptions,
              subtitle: AppLocalizations.of(context)!.noPrescriptionsSubtitle,
              actionLabel: AppLocalizations.of(context)!.prescriptionAdd,
              onAction: () => context.push('/prescription'),
            )
          : RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () async => ref.invalidate(prescriptionsProvider),
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
                itemCount: prescriptions.length,
                itemBuilder: (context, index) {
                  final prescription = prescriptions[index];
                  return _PrescriptionCard(
                    prescription: prescription,
                    onDelete: () {
                      ref.read(prescriptionsProvider.notifier).delete(prescription.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(AppLocalizations.of(context)!.prescriptionDeleted),
                          backgroundColor: AppColors.success,
                          behavior: SnackBarBehavior.floating,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/prescription'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add, size: 22),
        label: Text(
          AppLocalizations.of(context)!.prescriptionAdd,
          style: AppTextStyles.labelLarge(context).copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}

class _PrescriptionCard extends StatelessWidget {
  const _PrescriptionCard({
    required this.prescription,
    required this.onDelete,
  });

  final dynamic prescription;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final date = prescription.createdAt != null
        ? DateFormat('MMM d, yyyy').format(prescription.createdAt!)
        : '';
    final isUploaded = prescription.type == 'uploaded';

    return Dismissible(
      key: ValueKey(prescription.id),
      direction: DismissDirection.endToStart,
      background: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 28),
      ),
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(
              AppLocalizations.of(context)!.deletePrescription,
              style: AppTextStyles.headlineSmall(context),
            ),
            content: Text(
              AppLocalizations.of(context)!.prescriptionDeleteConfirm,
              style: AppTextStyles.bodyMedium(context),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(
                  AppLocalizations.of(context)!.cancel,
                  style: AppTextStyles.labelLarge(context).copyWith(color: Colors.grey.shade600),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(
                  AppLocalizations.of(context)!.delete,
                  style: AppTextStyles.labelLarge(context).copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => onDelete(),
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
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isUploaded
                        ? AppColors.info.withOpacity(0.1)
                        : AppColors.success.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    isUploaded ? 'Uploaded' : 'Manual',
                    style: AppTextStyles.labelSmall(context).copyWith(
                      color: isUploaded ? AppColors.info : AppColors.success,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const Spacer(),
                if (date.isNotEmpty)
                  Text(
                    date,
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: Colors.grey.shade500,
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                _buildPreviewValue(context, 'SPH R', prescription.sphereRight?.toString() ?? '-'),
                const SizedBox(width: 12),
                _buildPreviewValue(context, 'SPH L', prescription.sphereLeft?.toString() ?? '-'),
                const SizedBox(width: 12),
                _buildPreviewValue(context, 'CYL R', prescription.cylinderRight?.toString() ?? '-'),
                const SizedBox(width: 12),
                _buildPreviewValue(context, 'CYL L', prescription.cylinderLeft?.toString() ?? '-'),
              ],
            ),
            if (prescription.pd != null) ...[
              const SizedBox(height: 8),
              Text(
                'PD: ${prescription.pd}',
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildPreviewValue(BuildContext context, String label, String value) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: AppTextStyles.labelSmall(context).copyWith(
                color: Colors.grey.shade500,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: AppTextStyles.titleSmall(context).copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
