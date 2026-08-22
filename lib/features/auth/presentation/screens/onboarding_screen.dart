import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:eyewear_shop/core/theme/app_colors.dart';
import 'package:eyewear_shop/core/theme/text_styles.dart';
import 'package:eyewear_shop/data/services/hive_service.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _pageController;
  int _currentPage = 0;

  static const int _totalPages = 3;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  Future<void> _onComplete() async {
    await HiveService.instance.setOnboardingComplete();
    if (mounted) {
      context.go('/login');
    }
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      _onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.lightBackground,
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 16, right: 20),
                child: TextButton(
                  onPressed: _onComplete,
                  child: Text(
                    'Skip',
                    style: AppTextStyles.titleMedium(context).copyWith(
                      color: AppColors.primary.withOpacity(0.7),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: _totalPages,
                onPageChanged: (index) {
                  setState(() => _currentPage = index);
                },
                itemBuilder: (context, index) {
                  return _OnboardingPage(
                    data: _pages[index],
                    index: index,
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  _totalPages,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: _currentPage == index ? 32 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: _currentPage == index
                          ? AppColors.primary
                          : AppColors.primary.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: ElevatedButton(
                  onPressed: _nextPage,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: AppColors.primary.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    _currentPage == _totalPages - 1 ? 'Get Started' : 'Next',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.5,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
    );
  }
}

class _OnboardingData {
  final IconData icon;
  final String title;
  final String description;
  final Color color;

  const _OnboardingData({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
}

const List<_OnboardingData> _pages = [
  _OnboardingData(
    icon: Icons.view_in_ar_outlined,
    title: 'Try Before You Buy',
    description:
        'Use our virtual try-on technology to see how frames look on your face before making a purchase.',
    color: AppColors.primary,
  ),
  _OnboardingData(
    icon: Icons.document_scanner_outlined,
    title: 'Upload Your Prescription',
    description:
        'Easily upload your prescription or enter your eye details for a perfect lens fit.',
    color: AppColors.info,
  ),
  _OnboardingData(
    icon: Icons.local_shipping_outlined,
    title: 'Fast Delivery',
    description:
        'Get your favorite eyewear delivered to your doorstep across Pakistan in just a few days.',
    color: AppColors.success,
  ),
];

class _OnboardingPage extends StatelessWidget {
  const _OnboardingPage({
    required this.data,
    required this.index,
  });

  final _OnboardingData data;
  final int index;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: size.width * 0.5,
            height: size.width * 0.5,
            decoration: BoxDecoration(
              color: data.color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(
              data.icon,
              size: size.width * 0.22,
              color: data.color,
            ),
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: (index * 200).ms)
              .scale(
                begin: const Offset(0.8, 0.8),
                end: const Offset(1, 1),
                duration: 500.ms,
                delay: (index * 200).ms,
                curve: Curves.easeOutBack,
              ),
          const SizedBox(height: 48),
          Text(
            data.title,
            textAlign: TextAlign.center,
            style: AppTextStyles.displaySmall(context).copyWith(
              fontWeight: FontWeight.bold,
              color: AppColors.lightOnBackground,
            ),
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: (index * 200 + 100).ms)
              .slideY(begin: 0.2, end: 0, duration: 500.ms, delay: (index * 200 + 100).ms),
          const SizedBox(height: 16),
          Text(
            data.description,
            textAlign: TextAlign.center,
            style: AppTextStyles.bodyLarge(context).copyWith(
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          )
              .animate()
              .fadeIn(duration: 500.ms, delay: (index * 200 + 200).ms)
              .slideY(begin: 0.2, end: 0, duration: 500.ms, delay: (index * 200 + 200).ms),
        ],
      ),
    );
  }
}
