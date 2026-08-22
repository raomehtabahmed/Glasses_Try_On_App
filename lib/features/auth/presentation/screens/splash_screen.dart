import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/data/services/hive_service.dart';
import 'package:eyewear_shop/data/services/auth_service.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateAfterDelay();
  }

  Future<void> _navigateAfterDelay() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final settings = HiveService.instance.getSettings();
    final authService = AuthService();
    final user = authService.currentUser;

    if (!settings.onboardingComplete) {
      context.go('/onboarding');
    } else if (user != null) {
      final role = await authService.getUserRole(user.uid);
      if (role == 'admin') {
        context.go('/admin/dashboard');
      } else {
        context.go('/home');
      }
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: SafeArea(
        child: SizedBox(
          width: size.width,
          height: size.height,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 3),
              Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.visibility_outlined,
                  size: 64,
                  color: Colors.white,
                ),
              )
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 200.ms)
                  .scale(
                    begin: const Offset(0.5, 0.5),
                    end: const Offset(1, 1),
                    duration: 600.ms,
                    delay: 200.ms,
                    curve: Curves.easeOutBack,
                  ),
              const SizedBox(height: 24),
              Text(
                'EyeWear Shop',
                style: AppTextStyles.displayLarge(context).copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 600.ms)
                  .slideY(begin: 0.3, end: 0, duration: 500.ms, delay: 600.ms),
              const SizedBox(height: 8),
              Text(
                'Try Before You Buy',
                style: AppTextStyles.bodyLarge(context).copyWith(
                  color: Colors.white.withOpacity(0.8),
                  letterSpacing: 0.8,
                ),
              )
                  .animate()
                  .fadeIn(duration: 500.ms, delay: 900.ms)
                  .slideY(begin: 0.3, end: 0, duration: 500.ms, delay: 900.ms),
              const Spacer(flex: 3),
              Padding(
                padding: const EdgeInsets.only(bottom: 48),
                child: Column(
                  children: [
                    SizedBox(
                      width: 36,
                      height: 36,
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          Colors.white.withOpacity(0.8),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 1400.ms),
                    const SizedBox(height: 16),
                    Text(
                      'Loading...',
                      style: AppTextStyles.bodySmall(context).copyWith(
                        color: Colors.white.withOpacity(0.6),
                      ),
                    ).animate().fadeIn(duration: 400.ms, delay: 1400.ms),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
