import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:eyewear_shop/features/auth/presentation/screens/splash_screen.dart';
import 'package:eyewear_shop/features/auth/presentation/screens/onboarding_screen.dart';
import 'package:eyewear_shop/features/auth/presentation/screens/login_screen.dart';
import 'package:eyewear_shop/features/auth/presentation/screens/role_selection_screen.dart';
import 'package:eyewear_shop/features/customer/home/presentation/screens/customer_home_screen.dart';
import 'package:eyewear_shop/features/customer/shop/presentation/screens/product_listing_screen.dart';
import 'package:eyewear_shop/features/customer/shop/presentation/screens/product_detail_screen.dart';
import 'package:eyewear_shop/features/customer/try_on/presentation/screens/try_on_screen.dart';
import 'package:eyewear_shop/features/customer/cart_checkout/presentation/screens/cart_screen.dart';
import 'package:eyewear_shop/features/customer/cart_checkout/presentation/screens/prescription_screen.dart';
import 'package:eyewear_shop/features/customer/cart_checkout/presentation/screens/checkout_screen.dart';
import 'package:eyewear_shop/features/customer/cart_checkout/presentation/screens/order_confirmation_screen.dart';
import 'package:eyewear_shop/features/customer/orders/presentation/screens/my_orders_screen.dart';
import 'package:eyewear_shop/features/customer/orders/presentation/screens/order_detail_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/customer_menu_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/account_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/my_prescriptions_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/settings_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/help_support_screen.dart';
import 'package:eyewear_shop/features/customer/menu/presentation/screens/dispute_form_screen.dart';
import 'package:eyewear_shop/features/admin/dashboard/presentation/screens/admin_dashboard_screen.dart';
import 'package:eyewear_shop/features/admin/inventory/presentation/screens/inventory_list_screen.dart';
import 'package:eyewear_shop/features/admin/inventory/presentation/screens/add_edit_product_screen.dart';
import 'package:eyewear_shop/features/admin/orders_management/presentation/screens/orders_management_screen.dart';
import 'package:eyewear_shop/features/admin/orders_management/presentation/screens/admin_order_detail_screen.dart';
import 'package:eyewear_shop/features/admin/disputes/presentation/screens/disputes_screen.dart';
import 'package:eyewear_shop/features/admin/disputes/presentation/screens/dispute_detail_screen.dart';
import 'package:eyewear_shop/features/admin/payments/presentation/screens/payments_screen.dart';
import 'package:eyewear_shop/features/admin/printing/presentation/screens/printing_screen.dart';
import 'package:eyewear_shop/features/admin/settings/presentation/screens/admin_settings_screen.dart';

enum UserRole { guest, customer, admin }

final authStateProvider = StateProvider<UserRole>((ref) => UserRole.guest);
final hasSeenOnboardingProvider = StateProvider<bool>((ref) => false);

final _customerNavigatorKey = GlobalKey<NavigatorState>();
final _adminNavigatorKey = GlobalKey<NavigatorState>();

class CustomerShellScreen extends StatelessWidget {
  const CustomerShellScreen({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.storefront_outlined), selectedIcon: Icon(Icons.storefront), label: 'Shop'),
          NavigationDestination(icon: Icon(Icons.view_in_ar_outlined), selectedIcon: Icon(Icons.view_in_ar), label: 'Try On'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.menu_outlined), selectedIcon: Icon(Icons.menu), label: 'Menu'),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/shop')) return 1;
    if (location.startsWith('/try-on')) return 2;
    if (location.startsWith('/orders')) return 3;
    if (location.startsWith('/menu') || location.startsWith('/account') || location.startsWith('/settings')) return 4;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0: context.go('/home');
      case 1: context.go('/shop');
      case 2: context.go('/try-on');
      case 3: context.go('/orders');
      case 4: context.go('/menu');
    }
  }
}

class AdminShellScreen extends StatelessWidget {
  const AdminShellScreen({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _calculateSelectedIndex(context),
        onDestinationSelected: (index) => _onItemTapped(index, context),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Dashboard'),
          NavigationDestination(icon: Icon(Icons.inventory_2_outlined), selectedIcon: Icon(Icons.inventory_2), label: 'Inventory'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), selectedIcon: Icon(Icons.receipt_long), label: 'Orders'),
          NavigationDestination(icon: Icon(Icons.gavel_outlined), selectedIcon: Icon(Icons.gavel), label: 'Disputes'),
          NavigationDestination(icon: Icon(Icons.payments_outlined), selectedIcon: Icon(Icons.payments), label: 'Payments'),
          NavigationDestination(icon: Icon(Icons.print_outlined), selectedIcon: Icon(Icons.print), label: 'Printing'),
        ],
      ),
    );
  }

  int _calculateSelectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    if (location.startsWith('/admin/inventory') || location.startsWith('/admin/add-product') || location.startsWith('/admin/edit-product')) return 1;
    if (location.startsWith('/admin/orders')) return 2;
    if (location.startsWith('/admin/disputes')) return 3;
    if (location.startsWith('/admin/payments')) return 4;
    if (location.startsWith('/admin/printing')) return 5;
    return 0;
  }

  void _onItemTapped(int index, BuildContext context) {
    switch (index) {
      case 0: context.go('/admin/dashboard');
      case 1: context.go('/admin/inventory');
      case 2: context.go('/admin/orders');
      case 3: context.go('/admin/disputes');
      case 4: context.go('/admin/payments');
      case 5: context.go('/admin/printing');
    }
  }
}

final appRouterProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(authStateProvider);
  final hasSeenOnboarding = ref.watch(hasSeenOnboardingProvider);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final isOnboardingRoute = state.uri.toString() == '/onboarding';
      final isSplashRoute = state.uri.toString() == '/splash';
      final isAuthRoute = state.uri.toString() == '/login' || state.uri.toString() == '/role-selection';

      if (!hasSeenOnboarding && !isSplashRoute && !isOnboardingRoute) {
        return '/onboarding';
      }

      if (authState == UserRole.guest && !isSplashRoute && !isOnboardingRoute && !isAuthRoute) {
        return '/login';
      }

      return null;
    },
    routes: [
      GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (context, state) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      GoRoute(path: '/role-selection', builder: (context, state) => const RoleSelectionScreen()),

      ShellRoute(
        navigatorKey: _customerNavigatorKey,
        builder: (context, state, child) => CustomerShellScreen(child: child),
        routes: [
          GoRoute(path: '/home', builder: (context, state) => const CustomerHomeScreen()),
          GoRoute(path: '/shop', builder: (context, state) => const ProductListingScreen()),
          GoRoute(
            path: '/shop/:productId',
            builder: (context, state) => ProductDetailScreen(productId: state.pathParameters['productId']!),
          ),
          GoRoute(path: '/try-on', builder: (context, state) => const TryOnScreen()),
          GoRoute(path: '/cart', builder: (context, state) => const CartScreen()),
          GoRoute(path: '/prescription', builder: (context, state) => const PrescriptionScreen()),
          GoRoute(path: '/checkout', builder: (context, state) => const CheckoutScreen()),
          GoRoute(
            path: '/order-confirmation/:orderId',
            builder: (context, state) => OrderConfirmationScreen(orderId: state.pathParameters['orderId']!),
          ),
          GoRoute(path: '/orders', builder: (context, state) => const MyOrdersScreen()),
          GoRoute(
            path: '/orders/:orderId',
            builder: (context, state) => OrderDetailScreen(orderId: state.pathParameters['orderId']!),
          ),
          GoRoute(path: '/menu', builder: (context, state) => const CustomerMenuScreen()),
          GoRoute(path: '/account', builder: (context, state) => const AccountScreen()),
          GoRoute(path: '/prescriptions', builder: (context, state) => const MyPrescriptionsScreen()),
          GoRoute(path: '/settings', builder: (context, state) => const SettingsScreen()),
          GoRoute(path: '/help-support', builder: (context, state) => const HelpSupportScreen()),
          GoRoute(path: '/raise-dispute', builder: (context, state) => const DisputeFormScreen()),
        ],
      ),

      ShellRoute(
        navigatorKey: _adminNavigatorKey,
        builder: (context, state, child) => AdminShellScreen(child: child),
        routes: [
          GoRoute(path: '/admin/dashboard', builder: (context, state) => const AdminDashboardScreen()),
          GoRoute(path: '/admin/inventory', builder: (context, state) => const InventoryListScreen()),
          GoRoute(path: '/admin/add-product', builder: (context, state) => const AddEditProductScreen()),
          GoRoute(
            path: '/admin/edit-product/:productId',
            builder: (context, state) => AddEditProductScreen(productId: state.pathParameters['productId']),
          ),
          GoRoute(path: '/admin/orders', builder: (context, state) => const OrdersManagementScreen()),
          GoRoute(
            path: '/admin/orders/:orderId',
            builder: (context, state) => AdminOrderDetailScreen(orderId: state.pathParameters['orderId']!),
          ),
          GoRoute(path: '/admin/disputes', builder: (context, state) => const DisputesScreen()),
          GoRoute(
            path: '/admin/disputes/:disputeId',
            builder: (context, state) => DisputeDetailScreen(disputeId: state.pathParameters['disputeId']!),
          ),
          GoRoute(path: '/admin/payments', builder: (context, state) => const PaymentsScreen()),
          GoRoute(path: '/admin/printing', builder: (context, state) => const PrintingScreen()),
          GoRoute(path: '/admin/settings', builder: (context, state) => const AdminSettingsScreen()),
        ],
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 64, color: Colors.red),
            const SizedBox(height: 16),
            Text('Page not found', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 8),
            Text(state.error?.toString() ?? 'Unknown error', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.grey)),
            const SizedBox(height: 24),
            ElevatedButton(onPressed: () => context.go('/home'), child: const Text('Go Home')),
          ],
        ),
      ),
    ),
  );
});
