import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eyewear_shop/data/models/hive_models.dart';
import 'package:eyewear_shop/data/services/hive_service.dart';

class CartNotifier extends StateNotifier<List<HiveCartItem>> {
  CartNotifier() : super(HiveService.instance.getCartItems());

  void addItem({
    required String productId,
    required String productName,
    required String productImage,
    String? selectedLensOptionId,
    String? selectedLensOptionName,
    required double unitPrice,
    double lensPriceModifier = 0,
    int quantity = 1,
  }) {
    final item = HiveCartItem(
      productId: productId,
      productName: productName,
      productImage: productImage,
      selectedLensOptionId: selectedLensOptionId,
      selectedLensOptionName: selectedLensOptionName,
      unitPrice: unitPrice,
      lensPriceModifier: lensPriceModifier,
      quantity: quantity,
      addedAt: DateTime.now(),
    );
    HiveService.instance.addToCart(item);
    state = HiveService.instance.getCartItems();
  }

  void removeItem(String productId) {
    final index = state.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      HiveService.instance.removeFromCart(index);
      state = HiveService.instance.getCartItems();
    }
  }

  void removeItemAtIndex(int index) {
    HiveService.instance.removeFromCart(index);
    state = HiveService.instance.getCartItems();
  }

  void updateQuantity(String productId, int quantity) {
    final index = state.indexWhere((item) => item.productId == productId);
    if (index != -1) {
      if (quantity <= 0) {
        HiveService.instance.removeFromCart(index);
      } else {
        HiveService.instance.updateCartItemQuantity(index, quantity);
      }
      state = HiveService.instance.getCartItems();
    }
  }

  void clearCart() {
    HiveService.instance.clearCart();
    state = [];
  }

  double getTotal() => HiveService.instance.getCartTotal();

  int getItemCount() => HiveService.instance.getCartItemCount();

  bool isProductInCart(String productId) {
    return state.any((item) => item.productId == productId);
  }
}

final cartProvider =
    StateNotifierProvider<CartNotifier, List<HiveCartItem>>((ref) {
  return CartNotifier();
});

final cartItemCountProvider = Provider<int>((ref) {
  final cart = ref.watch(cartProvider);
  int count = 0;
  for (final item in cart) {
    count += item.quantity;
  }
  return count;
});

final cartTotalProvider = Provider<double>((ref) {
  final cart = ref.watch(cartProvider);
  double total = 0;
  for (final item in cart) {
    total += item.totalPrice;
  }
  return total;
});
