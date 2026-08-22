import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_app_bar.dart';
import 'package:eyewear_shop/core/widgets/custom_text_field.dart';
import 'package:eyewear_shop/core/widgets/primary_button.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/providers/menu_providers.dart';

class DisputeFormScreen extends ConsumerStatefulWidget {
  const DisputeFormScreen({super.key});

  @override
  ConsumerState<DisputeFormScreen> createState() => _DisputeFormScreenState();
}

class _DisputeFormScreenState extends ConsumerState<DisputeFormScreen> {
  String? _selectedOrderId;
  String? _selectedReason;
  final _descriptionController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final picker = ImagePicker();
    final pickedFiles = await picker.pickMultiImage(
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 80,
    );
    final currentCount = ref.read(disputeImagesProvider).length;
    final remaining = 3 - currentCount;
    if (remaining <= 0) return;
    for (final file in pickedFiles.take(remaining)) {
      ref.read(disputeImagesProvider.notifier).add(file.path);
    }
  }

  void _takePhoto() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.camera,
      maxWidth: 1024,
      maxHeight: 1024,
      imageQuality: 80,
    );
    if (picked != null) {
      ref.read(disputeImagesProvider.notifier).add(picked.path);
    }
  }

  Future<void> _submitDispute() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isSubmitting = true);
    await Future.delayed(const Duration(seconds: 2));
    setState(() => _isSubmitting = false);
    if (mounted) {
      ref.read(disputeImagesProvider.notifier).clear();
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                  color: AppColors.success,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.check_rounded, color: Colors.white, size: 36),
              ),
              const SizedBox(height: 16),
              Text(
                AppLocalizations.of(context)!.success,
                style: AppTextStyles.headlineSmall(context),
              ),
              const SizedBox(height: 8),
              Text(
                AppLocalizations.of(context)!.disputeRaised,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMedium(context).copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                context.pop();
              },
              child: Text(
                AppLocalizations.of(context)!.ok,
                style: AppTextStyles.labelLarge(context).copyWith(
                  color: AppColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final disputeImages = ref.watch(disputeImagesProvider);
    final reasons = ref.watch(disputeReasonsProvider);
    final mockOrders = ['ORD-20260801-001', 'ORD-20260715-042', 'ORD-20260628-108'];

    return Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context)!.raiseDispute),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppLocalizations.of(context)!.orderNumber,
                style: AppTextStyles.titleMedium(context),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedOrderId,
                    hint: Text(
                      'Select Order ID',
                      style: AppTextStyles.bodyMedium(context).copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                    items: mockOrders.map((id) {
                      return DropdownMenuItem(
                        value: id,
                        child: Text(id, style: AppTextStyles.bodyMedium(context)),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => _selectedOrderId = v),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                AppLocalizations.of(context)!.disputeReason,
                style: AppTextStyles.titleMedium(context),
              ),
              const SizedBox(height: 8),
              Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    isExpanded: true,
                    value: _selectedReason,
                    hint: Text(
                      'Select Reason',
                      style: AppTextStyles.bodyMedium(context).copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                    items: reasons.map((r) {
                      return DropdownMenuItem(
                        value: r['value'],
                        child: Text(r['label']!, style: AppTextStyles.bodyMedium(context)),
                      );
                    }).toList(),
                    onChanged: (v) => setState(() => _selectedReason = v),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              CustomTextField(
                label: AppLocalizations.of(context)!.disputeDescription,
                controller: _descriptionController,
                maxLines: 5,
                hint: 'Describe your issue in detail...',
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return AppLocalizations.of(context)!.requiredField;
                  if (v.trim().length < 10) return AppLocalizations.of(context)!.invalidInput;
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Text(
                'Attachments (up to 3)',
                style: AppTextStyles.titleMedium(context),
              ),
              const SizedBox(height: 8),
              _buildImageSection(disputeImages),
              const SizedBox(height: 32),
              PrimaryButton(
                text: AppLocalizations.of(context)!.submit,
                isLoading: _isSubmitting,
                onPressed: _selectedOrderId == null || _selectedReason == null
                    ? null
                    : _submitDispute,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImageSection(List<String> images) {
    return SizedBox(
      height: 100,
      child: ListView(
        scrollDirection: Axis.horizontal,
        children: [
          ...images.asMap().entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: Colors.grey.shade200,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.file(
                      File(entry.value),
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () {
                        ref.read(disputeImagesProvider.notifier).remove(entry.key);
                      },
                      child: Container(
                        width: 24,
                        height: 24,
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 1.5),
                        ),
                        child: const Icon(Icons.close, size: 14, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
          if (images.length < 3) ...[
            GestureDetector(
              onTap: _showImageSourceSheet,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: AppColors.primary.withOpacity(0.3),
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                  color: AppColors.primary.withOpacity(0.04),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_outlined,
                      size: 28,
                      color: AppColors.primary.withOpacity(0.6),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add',
                      style: AppTextStyles.labelSmall(context).copyWith(
                        color: AppColors.primary.withOpacity(0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showImageSourceSheet() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              ListTile(
                leading: const Icon(Icons.camera_alt_outlined, color: AppColors.primary),
                title: Text(
                  AppLocalizations.of(context)!.takePhoto,
                  style: AppTextStyles.bodyLarge(context),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _takePhoto();
                },
              ),
              ListTile(
                leading: const Icon(Icons.photo_library_outlined, color: AppColors.primary),
                title: Text(
                  AppLocalizations.of(context)!.chooseFromGallery,
                  style: AppTextStyles.bodyLarge(context),
                ),
                onTap: () {
                  Navigator.of(ctx).pop();
                  _pickImages();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
