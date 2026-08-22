import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_app_bar.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/providers/app_providers.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/providers/menu_providers.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(appLocaleProvider);
    final currentTheme = ref.watch(themeModeNotifierProvider);
    final pushEnabled = ref.watch(pushNotificationsEnabledProvider);

    return Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context)!.settings),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            _buildSectionHeader(context, AppLocalizations.of(context)!.language),
            _buildLanguageSection(context, ref, currentLocale),
            const SizedBox(height: 24),
            _buildSectionHeader(context, AppLocalizations.of(context)!.theme),
            _buildThemeSection(context, ref, currentTheme),
            const SizedBox(height: 24),
            _buildSectionHeader(context, AppLocalizations.of(context)!.notifications),
            _buildNotificationsSection(context, ref, pushEnabled),
            const SizedBox(height: 24),
            _buildSectionHeader(context, AppLocalizations.of(context)!.privacyPolicy),
            _buildCacheSection(context, ref),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(BuildContext context, String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: AppTextStyles.titleMedium(context).copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildLanguageSection(BuildContext context, WidgetRef ref, Locale currentLocale) {
    final isEnglish = currentLocale.languageCode == 'en';

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
        children: [
          _buildRadioTile(
            context,
            icon: Icons.language_rounded,
            title: AppLocalizations.of(context)!.english,
            value: isEnglish,
            onChanged: () {
              ref.read(appLocaleProvider.notifier).setLocale('en');
            },
          ),
          Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          _buildRadioTile(
            context,
            icon: Icons.language_rounded,
            title: AppLocalizations.of(context)!.urdu,
            value: !isEnglish,
            onChanged: () {
              ref.read(appLocaleProvider.notifier).setLocale('ur');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildThemeSection(BuildContext context, WidgetRef ref, ThemeMode currentTheme) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
        children: [
          _buildRadioTile(
            context,
            icon: Icons.light_mode_outlined,
            title: AppLocalizations.of(context)!.lightMode,
            value: currentTheme == ThemeMode.light,
            onChanged: () {
              ref.read(themeModeNotifierProvider.notifier).setThemeMode(ThemeMode.light);
            },
          ),
          Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          _buildRadioTile(
            context,
            icon: Icons.dark_mode_outlined,
            title: AppLocalizations.of(context)!.darkMode,
            value: currentTheme == ThemeMode.dark,
            onChanged: () {
              ref.read(themeModeNotifierProvider.notifier).setThemeMode(ThemeMode.dark);
            },
          ),
          Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          _buildRadioTile(
            context,
            icon: Icons.phone_android_rounded,
            title: AppLocalizations.of(context)!.systemDefault,
            value: currentTheme == ThemeMode.system,
            onChanged: () {
              ref.read(themeModeNotifierProvider.notifier).setThemeMode(ThemeMode.system);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsSection(BuildContext context, WidgetRef ref, bool pushEnabled) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.notifications_outlined, size: 22, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                AppLocalizations.of(context)!.pushNotifications,
                style: AppTextStyles.titleMedium(context),
              ),
            ),
            Switch.adaptive(
              value: pushEnabled,
              onChanged: (_) => ref.read(pushNotificationsEnabledProvider.notifier).toggle(),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCacheSection(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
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
      child: InkWell(
        onTap: () {
          showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              title: Text(
                AppLocalizations.of(context)!.settingsClearCache,
                style: AppTextStyles.headlineSmall(context),
              ),
              content: Text(
                AppLocalizations.of(context)!.settingsClearCacheConfirm,
                style: AppTextStyles.bodyMedium(context),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(
                    AppLocalizations.of(context)!.cancel,
                    style: AppTextStyles.labelLarge(context).copyWith(color: Colors.grey.shade600),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(ctx).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(AppLocalizations.of(context)!.settingsCacheCleared),
                        backgroundColor: AppColors.success,
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    );
                  },
                  child: Text(
                    AppLocalizations.of(context)!.confirm,
                    style: AppTextStyles.labelLarge(context).copyWith(
                      color: AppColors.primary,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.warning.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.cleaning_services_outlined, size: 22, color: AppColors.warning),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  AppLocalizations.of(context)!.settingsClearCache,
                  style: AppTextStyles.titleMedium(context),
                ),
              ),
              Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRadioTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required bool value,
    required VoidCallback onChanged,
  }) {
    return InkWell(
      onTap: onChanged,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: value
                    ? AppColors.primary.withOpacity(0.1)
                    : AppColors.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 22, color: value ? AppColors.primary : Colors.grey.shade600),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.titleMedium(context).copyWith(
                  color: value ? AppColors.primary : null,
                  fontWeight: value ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            Radio<bool>(
              value: true,
              groupValue: value,
              onChanged: (_) => onChanged(),
              activeColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
