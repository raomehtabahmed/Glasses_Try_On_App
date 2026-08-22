import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eyewear_shop/data/models/hive_models.dart';
import 'package:eyewear_shop/providers/app_providers.dart';

final currentCheckoutStepProvider = StateProvider<int>((ref) => 0);

final shippingAddressProvider = StateProvider<Map<String, String>>((ref) => {});

final selectedPaymentMethodProvider = StateProvider<String>((ref) => 'cod');

final prescriptionProvider = StateProvider<HivePrescription?>((ref) => null);

final orderTotalProvider = Provider<double>((ref) {
  final cartItems = ref.watch(cartItemsProvider);
  final itemsTotal = cartItems.fold<double>(
    0,
    (sum, item) => sum + item.totalPrice,
  );
  return itemsTotal;
});

final placeOrderProvider =
    FutureProvider.family<bool, Map<String, dynamic>>((ref, params) async {
  await Future<void>.delayed(const Duration(seconds: 2));
  return true;
});

final savedAddressesProvider = FutureProvider<List<Map<String, String>>>(
  (ref) async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    return [
      {
        'id': '1',
        'fullName': 'Ahmed Khan',
        'phone': '03211234567',
        'addressLine1': '123 Main Boulevard',
        'addressLine2': 'Block C, Gulberg III',
        'city': 'Lahore',
        'province': 'Punjab',
        'postalCode': '54660',
        'isDefault': 'true',
      },
    ];
  },
);
