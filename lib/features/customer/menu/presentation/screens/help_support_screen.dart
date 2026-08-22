import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/core/widgets/custom_app_bar.dart';
import 'package:eyewear_shop/l10n/app_localizations.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/providers/menu_providers.dart';

class HelpSupportScreen extends ConsumerWidget {
  const HelpSupportScreen({super.key});

  static const String _phone = '+923001234567';
  static const String _whatsapp = '923001234567';
  static const String _email = 'support@eyewearshop.pk';

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  void _shareApp() {
    Share.share(
      'Check out Eyewear Shop - Premium eyewear with virtual try-on!\nhttps://eyewearshop.pk',
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final faqList = ref.watch(faqListProvider);

    return Scaffold(
      appBar: CustomAppBar(title: AppLocalizations.of(context)!.helpSupport),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            _buildSectionTitle(context, AppLocalizations.of(context)!.faq),
            _buildFaqSection(context, faqList),
            const SizedBox(height: 24),
            _buildSectionTitle(context, AppLocalizations.of(context)!.contactUs),
            _buildContactSection(context),
            const SizedBox(height: 24),
            _buildSectionTitle(context, AppLocalizations.of(context)!.aboutUs),
            _buildWorkingHours(context),
            const SizedBox(height: 24),
            _buildActionButtons(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(BuildContext context, String title) {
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

  Widget _buildFaqSection(BuildContext context, List<Map<String, String>> faqs) {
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
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Column(
          children: faqs.asMap().entries.map((entry) {
            final faq = entry.value;
            final isLast = entry.key == faqs.length - 1;
            return Column(
              children: [
                ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                  childrenPadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  shape: const Border(),
                  title: Text(
                    faq['question']!,
                    style: AppTextStyles.titleSmall(context).copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  iconColor: AppColors.primary,
                  collapsedIconColor: Colors.grey.shade500,
                  children: [
                    Text(
                      faq['answer']!,
                      style: AppTextStyles.bodyMedium(context).copyWith(
                        color: Colors.grey.shade600,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
                if (!isLast)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Divider(height: 1, color: Colors.grey.shade200),
                  ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildContactSection(BuildContext context) {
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
          _buildContactTile(
            context,
            icon: Icons.phone_outlined,
            title: 'Phone',
            subtitle: _phone,
            onTap: () => _launchUrl('tel:$_phone'),
          ),
          Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          _buildContactTile(
            context,
            icon: Icons.chat_bubble_outline,
            title: 'WhatsApp',
            subtitle: _phone,
            onTap: () => _launchUrl('https://wa.me/$_whatsapp'),
          ),
          Divider(height: 1, indent: 56, color: Colors.grey.shade200),
          _buildContactTile(
            context,
            icon: Icons.email_outlined,
            title: 'Email',
            subtitle: _email,
            onTap: () => _launchUrl('mailto:$_email'),
          ),
        ],
      ),
    );
  }

  Widget _buildContactTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.08),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 22, color: AppColors.primary),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.titleSmall(context).copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: AppTextStyles.bodySmall(context).copyWith(
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.open_in_new_rounded, size: 18, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }

  Widget _buildWorkingHours(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      padding: const EdgeInsets.all(20),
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
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.success.withOpacity(0.08),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.access_time_rounded, size: 22, color: AppColors.success),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Working Hours',
                  style: AppTextStyles.titleSmall(context).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Mon - Sat: 10:00 AM - 8:00 PM\nSunday: Closed',
                  style: AppTextStyles.bodySmall(context).copyWith(
                    color: Colors.grey.shade600,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: () => context.push('/dispute-form'),
              icon: const Icon(Icons.report_outlined, size: 20),
              label: Text(
                AppLocalizations.of(context)!.raiseDispute,
                style: AppTextStyles.labelLarge(context).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _shareApp,
              icon: const Icon(Icons.share_outlined, size: 20),
              label: Text(
                AppLocalizations.of(context)!.shareApp,
                style: AppTextStyles.labelLarge(context).copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.secondary,
                side: const BorderSide(color: AppColors.secondary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
