import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/utils/helpers/snackbar_helper.dart';
import 'package:eyewear_shop/features/auth/presentation/providers/auth_providers.dart';

class RoleSelectionScreen extends ConsumerStatefulWidget {
  const RoleSelectionScreen({super.key});

  @override
  ConsumerState<RoleSelectionScreen> createState() =>
      _RoleSelectionScreenState();
}

class _RoleSelectionScreenState extends ConsumerState<RoleSelectionScreen> {
  String? _selectedRole;
  bool _isLoading = false;

  Future<void> _selectRole(String role) async {
    setState(() {
      _selectedRole = role;
      _isLoading = true;
    });

    try {
      final auth = ref.read(authServiceProvider);
      final user = auth.currentUser;
      if (user == null) {
        if (mounted) {
          SnackBarHelper.showError(context, 'No authenticated user found');
        }
        return;
      }

      final repository = ref.read(authRepositoryProvider);
      await repository.setRole(uid: user.uid, role: role);

      if (!mounted) return;

      if (role == 'admin') {
        context.go('/admin/dashboard');
      } else {
        context.go('/home');
      }
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        SnackBarHelper.showError(context, 'Failed to set role: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: size.height * 0.08),
              Center(
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.person_outline,
                    size: 40,
                    color: AppColors.primary,
                  ),
                ),
              ).animate().fadeIn(duration: 500.ms).scale(
                    begin: const Offset(0.6, 0.6),
                    end: const Offset(1, 1),
                    duration: 500.ms,
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: 32),
              Text(
                'Choose Your Role',
                textAlign: TextAlign.center,
                style: AppTextStyles.displaySmall(context).copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 200.ms),
              const SizedBox(height: 12),
              Text(
                'Select how you want to use the app',
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyLarge(context).copyWith(
                  color: Colors.grey.shade600,
                ),
              ).animate().fadeIn(duration: 500.ms, delay: 300.ms),
              const SizedBox(height: 48),
              _RoleCard(
                icon: Icons.shopping_bag_outlined,
                title: "I'm a Customer",
                description:
                    'Browse and try on eyewear, upload prescriptions, and place orders.',
                color: AppColors.primary,
                isSelected: _selectedRole == 'customer',
                isLoading: _isLoading && _selectedRole == 'customer',
                onTap: () => _selectRole('customer'),
              ).animate().fadeIn(duration: 500.ms, delay: 400.ms).slideY(
                    begin: 0.2,
                    end: 0,
                    duration: 500.ms,
                    delay: 400.ms,
                  ),
              const SizedBox(height: 20),
              _RoleCard(
                icon: Icons.admin_panel_settings_outlined,
                title: "I'm an Admin/Staff",
                description:
                    'Manage inventory, process orders, handle payments, and view reports.',
                color: AppColors.secondary,
                isSelected: _selectedRole == 'admin',
                isLoading: _isLoading && _selectedRole == 'admin',
                onTap: () => _selectRole('admin'),
              ).animate().fadeIn(duration: 500.ms, delay: 500.ms).slideY(
                    begin: 0.2,
                    end: 0,
                    duration: 500.ms,
                    delay: 500.ms,
                  ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

class _RoleCard extends StatelessWidget {
  const _RoleCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
    required this.isSelected,
    required this.isLoading,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color color;
  final bool isSelected;
  final bool isLoading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.08) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: isSelected
                  ? color.withOpacity(0.15)
                  : Colors.black.withOpacity(0.04),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: isLoading
                  ? Padding(
                      padding: const EdgeInsets.all(16),
                      child: CircularProgressIndicator(
                        strokeWidth: 2.5,
                        valueColor: AlwaysStoppedAnimation<Color>(color),
                      ),
                    )
                  : Icon(
                      icon,
                      size: 32,
                      color: color,
                    ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleLarge(context).copyWith(
                      fontWeight: FontWeight.bold,
                      color: isSelected ? color : AppColors.lightOnBackground,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: Colors.grey.shade600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            if (!isLoading)
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_off,
                color: isSelected ? color : Colors.grey.shade400,
                size: 24,
              ),
          ],
        ),
      ),
    );
  }
}
