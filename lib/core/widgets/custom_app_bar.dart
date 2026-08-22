import 'package:flutter/material.dart';
import 'package:eyewear_shop/core/theme/app_colors.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({
    super.key,
    required this.title,
    this.leading,
    this.actions,
    this.elevation = 0,
    this.showBackButton = true,
    this.onBack,
    this.backgroundColor,
    this.foregroundColor,
    this.centerTitle = true,
  });

  final String title;
  final Widget? leading;
  final List<Widget>? actions;
  final double elevation;
  final bool showBackButton;
  final VoidCallback? onBack;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final bool centerTitle;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return AppBar(
      title: Text(
        title,
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          color: foregroundColor,
        ),
      ),
      centerTitle: centerTitle,
      elevation: elevation,
      backgroundColor: backgroundColor ?? Theme.of(context).scaffoldBackgroundColor,
      foregroundColor: foregroundColor,
      shadowColor: Colors.black.withOpacity(0.1),
      leading: _buildLeading(context, isRtl),
      actions: actions,
    );
  }

  Widget? _buildLeading(BuildContext context, bool isRtl) {
    if (leading != null) return leading;
    if (!showBackButton) return const SizedBox.shrink();

    return IconButton(
      icon: Icon(
        isRtl ? Icons.arrow_forward_ios_rounded : Icons.arrow_back_ios_rounded,
        size: 20,
        color: foregroundColor,
      ),
      onPressed: onBack ?? () => Navigator.of(context).pop(),
    );
  }
}