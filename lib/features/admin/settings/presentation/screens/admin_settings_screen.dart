import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_text_field.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';

class AdminSettingsScreen extends ConsumerStatefulWidget {
  const AdminSettingsScreen({super.key});

  @override
  ConsumerState<AdminSettingsScreen> createState() =>
      _AdminSettingsScreenState();
}

class _AdminSettingsScreenState extends ConsumerState<AdminSettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _shopNameController = TextEditingController(text: 'Eyewear Shop');
  final _shopAddressController =
      TextEditingController(text: '123 Main Street, Lahore');
  final _shopPhoneController = TextEditingController(text: '+92 300 1234567');
  final _shopEmailController =
      TextEditingController(text: 'info@eyewearshop.pk');

  // Business hours
  final Map<String, TimeOfDay> _openTimes = {
    'Mon': const TimeOfDay(hour: 9, minute: 0),
    'Tue': const TimeOfDay(hour: 9, minute: 0),
    'Wed': const TimeOfDay(hour: 9, minute: 0),
    'Thu': const TimeOfDay(hour: 9, minute: 0),
    'Fri': const TimeOfDay(hour: 9, minute: 0),
    'Sat': const TimeOfDay(hour: 10, minute: 0),
  };
  final Map<String, TimeOfDay> _closeTimes = {
    'Mon': const TimeOfDay(hour: 21, minute: 0),
    'Tue': const TimeOfDay(hour: 21, minute: 0),
    'Wed': const TimeOfDay(hour: 21, minute: 0),
    'Thu': const TimeOfDay(hour: 21, minute: 0),
    'Fri': const TimeOfDay(hour: 21, minute: 0),
    'Sat': const TimeOfDay(hour: 18, minute: 0),
  };
  final Map<String, bool> _dayEnabled = {
    'Mon': true,
    'Tue': true,
    'Wed': true,
    'Thu': true,
    'Fri': true,
    'Sat': true,
    'Sun': false,
  };

  bool _isSaving = false;

  @override
  void dispose() {
    _shopNameController.dispose();
    _shopAddressController.dispose();
    _shopPhoneController.dispose();
    _shopEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          AppLocalizations.of(context).settings,
          style: AppTextStyles.headlineMedium(context),
        ),
        centerTitle: false,
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _buildShopInfoSection(context),
            const SizedBox(height: 24),
            _buildBusinessHoursSection(context),
            const SizedBox(height: 24),
            _buildStaffManagementSection(context),
            const SizedBox(height: 24),
            _buildBranchInfoSection(context),
            const SizedBox(height: 24),
            _buildSaveButton(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildShopInfoSection(BuildContext context) {
    return _SectionCard(
      title: 'Store Settings',
      icon: Icons.store_outlined,
      children: [
        CustomTextField(
          label: 'Store Name',
          controller: _shopNameController,
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).address,
          controller: _shopAddressController,
          maxLines: 2,
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).phoneNumber,
          controller: _shopPhoneController,
          keyboardType: TextInputType.phone,
          prefixIcon: const Icon(Icons.phone_outlined, size: 20),
          validator: (v) =>
              v == null || v.isEmpty ? AppLocalizations.of(context).requiredField : null,
        ),
        const SizedBox(height: 14),
        CustomTextField(
          label: AppLocalizations.of(context).email,
          controller: _shopEmailController,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: const Icon(Icons.email_outlined, size: 20),
          validator: (v) {
            if (v == null || v.isEmpty) return AppLocalizations.of(context).requiredField;
            if (!v.contains('@')) return AppLocalizations.of(context).invalidValue;
            return null;
          },
        ),
        const SizedBox(height: 14),
        _buildLogoUpload(context),
      ],
    );
  }

  Widget _buildLogoUpload(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Store Logo',
          style: AppTextStyles.titleMedium(context),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: () {},
          child: Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primary.withOpacity(0.2),
                width: 2,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.camera_alt_outlined,
                    size: 28,
                    color: AppColors.primary.withOpacity(0.5)),
                const SizedBox(height: 4),
                Text(
                  AppLocalizations.of(context).addImage,
                  style: AppTextStyles.labelSmall(context).copyWith(
                    color: AppColors.primary,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildBusinessHoursSection(BuildContext context) {
    final days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

    return _SectionCard(
      title: 'Business Hours',
      icon: Icons.access_time_outlined,
      children: days.map((day) {
        final enabled = _dayEnabled[day] ?? false;
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            children: [
              SizedBox(
                width: 40,
                child: Text(
                  day,
                  style: AppTextStyles.titleSmall(context),
                ),
              ),
              Switch(
                value: enabled,
                onChanged: (v) => setState(() => _dayEnabled[day] = v),
                activeColor: AppColors.primary,
              ),
              if (enabled) ...[
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _pickTime(
                      context,
                      day,
                      true,
                    ),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _openTimes[day] != null
                            ? _openTimes[day]!.format(context)
                            : '--:--',
                        style: AppTextStyles.bodyMedium(context),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    'to',
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: Colors.grey.shade500,
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => _pickTime(context, day, false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _closeTimes[day] != null
                            ? _closeTimes[day]!.format(context)
                            : '--:--',
                        style: AppTextStyles.bodyMedium(context),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),
              ] else ...[
                const Spacer(),
                Text(
                  'Closed',
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Future<void> _pickTime(
      BuildContext context, String day, bool isOpen) async {
    final current = isOpen
        ? (_openTimes[day] ?? const TimeOfDay(hour: 9, minute: 0))
        : (_closeTimes[day] ?? const TimeOfDay(hour: 21, minute: 0));

    final picked = await showTimePicker(
      context: context,
      initialTime: current,
    );

    if (picked != null) {
      setState(() {
        if (isOpen) {
          _openTimes[day] = picked;
        } else {
          _closeTimes[day] = picked;
        }
      });
    }
  }

  Widget _buildStaffManagementSection(BuildContext context) {
    return _SectionCard(
      title: 'Staff Management',
      icon: Icons.people_outlined,
      children: [
        _StaffTile(
          name: 'Ali Khan',
          role: 'Manager',
          isActive: true,
          onEdit: () {},
          onDelete: () {},
        ),
        const SizedBox(height: 8),
        _StaffTile(
          name: 'Sara Ahmed',
          role: 'Sales',
          isActive: true,
          onEdit: () {},
          onDelete: () {},
        ),
        const SizedBox(height: 8),
        _StaffTile(
          name: 'Hassan Raza',
          role: 'Optician',
          isActive: false,
          onEdit: () {},
          onDelete: () {},
        ),
        const SizedBox(height: 12),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: _showAddStaffDialog,
            icon: const Icon(Icons.person_add_outlined, size: 18),
            label: Text(
              'Add Staff',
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
    );
  }

  Widget _buildBranchInfoSection(BuildContext context) {
    return _SectionCard(
      title: 'Branch Info',
      icon: Icons.location_city_outlined,
      children: [
        _InfoTile(
          label: 'Branch Name',
          value: 'Main Branch',
          onEdit: () {},
        ),
        const SizedBox(height: 8),
        _InfoTile(
          label: 'Branch ID',
          value: 'BR-001',
          onEdit: () {},
        ),
        const SizedBox(height: 8),
        _InfoTile(
          label: 'Branch Manager',
          value: 'Ali Khan',
          onEdit: () {},
        ),
      ],
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: _isSaving ? null : _saveSettings,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: _isSaving
            ? const SizedBox(
                height: 24,
                width: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              )
            : Text(
                AppLocalizations.of(context).save,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
      ),
    );
  }

  Future<void> _saveSettings() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isSaving = false);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context).profileUpdated),
        ),
      );
    }
  }

  void _showAddStaffDialog() {
    final nameController = TextEditingController();
    final roleController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Staff'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomTextField(
              label: 'Name',
              controller: nameController,
            ),
            const SizedBox(height: 12),
            CustomTextField(
              label: 'Role',
              controller: roleController,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppLocalizations.of(context).cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Staff added (demo)')),
              );
            },
            child: Text(AppLocalizations.of(context).save),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({
    required this.title,
    required this.icon,
    required this.children,
  });

  final String title;
  final IconData icon;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: 20, color: AppColors.primary),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: AppTextStyles.titleLarge(context),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _StaffTile extends StatelessWidget {
  const _StaffTile({
    required this.name,
    required this.role,
    required this.isActive,
    required this.onEdit,
    required this.onDelete,
  });

  final String name;
  final String role;
  final bool isActive;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.primary.withOpacity(0.1),
            child: Text(
              name[0].toUpperCase(),
              style: AppTextStyles.titleSmall(context).copyWith(
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: AppTextStyles.titleMedium(context),
                ),
                Row(
                  children: [
                    Text(
                      role,
                      style: AppTextStyles.bodySmall(context).copyWith(
                        color: Colors.grey.shade500,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: isActive ? AppColors.success : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.edit_outlined, size: 18),
            onPressed: onEdit,
          ),
          IconButton(
            icon: const Icon(Icons.delete_outline, size: 18,
                color: AppColors.error),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.onEdit,
  });

  final String label;
  final String value;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: AppTextStyles.bodySmall(context).copyWith(
                  color: Colors.grey.shade500,
                ),
              ),
              Text(value, style: AppTextStyles.bodyLarge(context)),
            ],
          ),
        ),
        IconButton(
          icon: const Icon(Icons.edit_outlined, size: 18),
          onPressed: onEdit,
        ),
      ],
    );
  }
}
