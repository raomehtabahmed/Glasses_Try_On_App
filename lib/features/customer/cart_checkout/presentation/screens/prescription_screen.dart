import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/utils/validators.dart';
import 'package:eyewear_shop/core/widgets/custom_text_field.dart';
import 'package:eyewear_shop/core/widgets/primary_button.dart';
import 'package:eyewear_shop/data/models/hive_models.dart';
import 'package:eyewear_shop/providers/app_providers.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import '../providers/checkout_providers.dart';

class PrescriptionScreen extends ConsumerStatefulWidget {
  const PrescriptionScreen({super.key});

  @override
  ConsumerState<PrescriptionScreen> createState() =>
      _PrescriptionScreenState();
}

class _PrescriptionScreenState extends ConsumerState<PrescriptionScreen> {
  int _selectedTab = 0;

  final _sphRightCtrl = TextEditingController();
  final _sphLeftCtrl = TextEditingController();
  final _cylRightCtrl = TextEditingController();
  final _cylLeftCtrl = TextEditingController();
  final _axisRightCtrl = TextEditingController();
  final _axisLeftCtrl = TextEditingController();
  final _pdCtrl = TextEditingController();
  final _notesCtrl = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  File? _uploadedFile;
  bool _isUploading = false;
  double _uploadProgress = 0;
  bool _saveToPrescriptions = false;

  @override
  void dispose() {
    _sphRightCtrl.dispose();
    _sphLeftCtrl.dispose();
    _cylRightCtrl.dispose();
    _cylLeftCtrl.dispose();
    _axisRightCtrl.dispose();
    _axisLeftCtrl.dispose();
    _pdCtrl.dispose();
    _notesCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);
    if (picked != null) {
      setState(() {
        _uploadedFile = File(picked.path);
        _isUploading = true;
      });
      for (var i = 0; i <= 10; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 200));
        if (!mounted) return;
        setState(() => _uploadProgress = i / 10);
      }
      if (!mounted) return;
      setState(() => _isUploading = false);
    }
  }

  void _incrementValue(TextEditingController ctrl, double min, double max,
      {double step = 0.25}) {
    final current = double.tryParse(ctrl.text) ?? 0;
    final next = (current + step).clamp(min, max);
    ctrl.text = next.toStringAsFixed(2);
  }

  void _decrementValue(TextEditingController ctrl, double min, double max,
      {double step = 0.25}) {
    final current = double.tryParse(ctrl.text) ?? 0;
    final next = (current - step).clamp(min, max);
    ctrl.text = next.toStringAsFixed(2);
  }

  void _incrementInt(TextEditingController ctrl, int min, int max,
      {int step = 1}) {
    final current = int.tryParse(ctrl.text) ?? 0;
    final next = (current + step).clamp(min, max);
    ctrl.text = next.toString();
  }

  void _decrementInt(TextEditingController ctrl, int min, int max,
      {int step = 1}) {
    final current = int.tryParse(ctrl.text) ?? 0;
    final next = (current - step).clamp(min, max);
    ctrl.text = next.toString();
  }

  void _continue() {
    if (_selectedTab == 0) {
      if (_uploadedFile == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(AppLocalizations.of(context)!.uploadFailed),
            backgroundColor: AppColors.error,
          ),
        );
        return;
      }
      ref.read(prescriptionProvider.notifier).state = HivePrescription(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: 'uploaded',
        fileUrl: _uploadedFile!.path,
        createdAt: DateTime.now(),
      );
    } else {
      if (!_formKey.currentState!.validate()) return;
      ref.read(prescriptionProvider.notifier).state = HivePrescription(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        type: 'manual',
        sphereRight: double.tryParse(_sphRightCtrl.text),
        sphereLeft: double.tryParse(_sphLeftCtrl.text),
        cylinderRight: double.tryParse(_cylRightCtrl.text),
        cylinderLeft: double.tryParse(_cylLeftCtrl.text),
        axisRight: int.tryParse(_axisRightCtrl.text),
        axisLeft: int.tryParse(_axisLeftCtrl.text),
        pd: double.tryParse(_pdCtrl.text),
        notes: _notesCtrl.text.isEmpty ? null : _notesCtrl.text,
        createdAt: DateTime.now(),
      );
      if (_saveToPrescriptions) {
        ref.read(prescriptionsProvider.notifier).save(
              ref.read(prescriptionProvider.notifier).state!,
            );
      }
    }
    context.go('/checkout');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context)!.prescriptionDetails,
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
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: _SegmentedToggle(
              selectedIndex: _selectedTab,
              labels: [
                AppLocalizations.of(context)!.uploadPrescription,
                AppLocalizations.of(context)!.manualEntry,
              ],
              onChanged: (index) => setState(() => _selectedTab = index),
            ),
          ),
          Expanded(
            child: _selectedTab == 0
                ? _buildUploadTab()
                : _buildManualTab(),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryButton(
              text: AppLocalizations.of(context)!.next,
              onPressed: _continue,
              icon: Icons.arrow_forward_rounded,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadTab() {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        GestureDetector(
          onTap: _pickFile,
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              color: Colors.grey.shade50,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _uploadedFile != null
                    ? AppColors.success
                    : Colors.grey.shade300,
                width: _uploadedFile != null ? 2 : 1,
              ),
            ),
            child: _uploadedFile != null
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.file(
                          _uploadedFile!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      if (_isUploading)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.black45,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CircularProgressIndicator(
                                value: _uploadProgress,
                                color: Colors.white,
                                strokeWidth: 3,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                AppLocalizations.of(context)!.loading,
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                    ],
                  )
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.cloud_upload_outlined,
                        size: 48,
                        color: Colors.grey.shade400,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        AppLocalizations.of(context)!.uploadPrescription,
                        style: AppTextStyles.titleMedium(context),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'JPG, PNG, PDF',
                        style: AppTextStyles.bodySmall(context).copyWith(
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
          ),
        ),
        if (_uploadedFile != null && !_isUploading) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.check_circle, color: AppColors.success, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  _uploadedFile!.path.split('/').last,
                  style: AppTextStyles.bodySmall(context),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20, color: AppColors.error),
                onPressed: () => setState(() {
                  _uploadedFile = null;
                  _uploadProgress = 0;
                }),
              ),
            ],
          ),
        ],
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: AppColors.info.withOpacity(0.08),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              const Icon(Icons.info_outline, color: AppColors.info, size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Supported formats: JPG, PNG, PDF. Max size: 5MB.',
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: AppColors.info,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildManualTab() {
    return Form(
      key: _formKey,
      child: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _SectionHeader(
            title: AppLocalizations.of(context)!.rightEye,
            icon: Icons.remove_red_eye_outlined,
          ),
          const SizedBox(height: 8),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.sphere,
            hint: '-20.00 to +20.00',
            controller: _sphRightCtrl,
            validator: Validators.sphere,
            onIncrement: () => _incrementValue(_sphRightCtrl, -20, 20),
            onDecrement: () => _decrementValue(_sphRightCtrl, -20, 20),
            tooltipText:
                'Sphere (SPH) corrects nearsightedness or farsightedness',
          ),
          const SizedBox(height: 12),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.cylinder,
            hint: '-6.00 to +6.00',
            controller: _cylRightCtrl,
            validator: Validators.cylinder,
            onIncrement: () => _incrementValue(_cylRightCtrl, -6, 6),
            onDecrement: () => _decrementValue(_cylRightCtrl, -6, 6),
            tooltipText:
                'Cylinder (CYL) corrects astigmatism',
          ),
          const SizedBox(height: 12),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.axis,
            hint: '0-180',
            controller: _axisRightCtrl,
            validator: Validators.axis,
            isInt: true,
            onIncrement: () => _incrementInt(_axisRightCtrl, 0, 180),
            onDecrement: () => _decrementInt(_axisRightCtrl, 0, 180),
            tooltipText:
                'Axis indicates the orientation of astigmatism correction',
          ),
          const SizedBox(height: 20),
          _SectionHeader(
            title: AppLocalizations.of(context)!.leftEye,
            icon: Icons.remove_red_eye_outlined,
          ),
          const SizedBox(height: 8),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.sphere,
            hint: '-20.00 to +20.00',
            controller: _sphLeftCtrl,
            validator: Validators.sphere,
            onIncrement: () => _incrementValue(_sphLeftCtrl, -20, 20),
            onDecrement: () => _decrementValue(_sphLeftCtrl, -20, 20),
            tooltipText:
                'Sphere (SPH) corrects nearsightedness or farsightedness',
          ),
          const SizedBox(height: 12),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.cylinder,
            hint: '-6.00 to +6.00',
            controller: _cylLeftCtrl,
            validator: Validators.cylinder,
            onIncrement: () => _incrementValue(_cylLeftCtrl, -6, 6),
            onDecrement: () => _decrementValue(_cylLeftCtrl, -6, 6),
            tooltipText:
                'Cylinder (CYL) corrects astigmatism',
          ),
          const SizedBox(height: 12),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.axis,
            hint: '0-180',
            controller: _axisLeftCtrl,
            validator: Validators.axis,
            isInt: true,
            onIncrement: () => _incrementInt(_axisLeftCtrl, 0, 180),
            onDecrement: () => _decrementInt(_axisLeftCtrl, 0, 180),
            tooltipText:
                'Axis indicates the orientation of astigmatism correction',
          ),
          const SizedBox(height: 20),
          _PrescriptionField(
            label: AppLocalizations.of(context)!.pd,
            hint: '40-80mm',
            controller: _pdCtrl,
            validator: Validators.pd,
            onIncrement: () => _incrementValue(_pdCtrl, 40, 80, step: 1),
            onDecrement: () => _decrementValue(_pdCtrl, 40, 80, step: 1),
            tooltipText:
                'Pupillary Distance is the distance between your pupils in mm',
          ),
          const SizedBox(height: 12),
          CustomTextField(
            label: AppLocalizations.of(context)!.prescriptionNotes,
            hint: AppLocalizations.of(context)!.prescriptionNotesHint,
            controller: _notesCtrl,
            maxLines: 3,
            keyboardType: TextInputType.multiline,
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Checkbox(
                value: _saveToPrescriptions,
                onChanged: (v) =>
                    setState(() => _saveToPrescriptions = v ?? false),
                activeColor: AppColors.primary,
              ),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.savePrescription,
                  style: AppTextStyles.bodyMedium(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
    );
  }
}

class _SegmentedToggle extends StatelessWidget {
  const _SegmentedToggle({
    required this.selectedIndex,
    required this.labels,
    required this.onChanged,
  });

  final int selectedIndex;
  final List<String> labels;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: List.generate(labels.length, (index) {
          final isSelected = index == selectedIndex;
          return Expanded(
            child: GestureDetector(
              onTap: () => onChanged(index),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(vertical: 12),
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.transparent,
                  borderRadius: BorderRadius.circular(10),
                ),
                alignment: Alignment.center,
                child: Text(
                  labels[index],
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : Colors.grey.shade600,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.primary),
        const SizedBox(width: 8),
        Text(title, style: AppTextStyles.titleLarge(context)),
      ],
    );
  }
}

class _PrescriptionField extends StatelessWidget {
  const _PrescriptionField({
    required this.label,
    required this.hint,
    required this.controller,
    this.validator,
    required this.onIncrement,
    required this.onDecrement,
    this.tooltipText,
    this.isInt = false,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final String? tooltipText;
  final bool isInt;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: CustomTextField(
            label: label,
            hint: hint,
            controller: controller,
            validator: validator,
            keyboardType: isInt
                ? TextInputType.number
                : const TextInputType.numberWithOptions(decimal: true),
            suffixIcon: tooltipText != null
                ? Tooltip(
                    message: tooltipText,
                    child: const Icon(
                      Icons.info_outline,
                      size: 18,
                      color: AppColors.info,
                    ),
                  )
                : null,
          ),
        ),
        const SizedBox(width: 8),
        Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _StepperButton(
              icon: Icons.add,
              onTap: onIncrement,
            ),
            const SizedBox(height: 4),
            _StepperButton(
              icon: Icons.remove,
              onTap: onDecrement,
            ),
          ],
        ),
      ],
    );
  }
}

class _StepperButton extends StatelessWidget {
  const _StepperButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18, color: AppColors.primary),
      ),
    );
  }
}
