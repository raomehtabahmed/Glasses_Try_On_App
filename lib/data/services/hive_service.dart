import 'package:hive_flutter/hive_flutter.dart';

import '../models/hive_models.dart';

class HiveService {
  HiveService._();

  static final HiveService instance = HiveService._();
  factory HiveService() => instance;

  static const String _cartBoxName = 'cart';
  static const String _prescriptionsBoxName = 'prescriptions';
  static const String _settingsBoxName = 'settings';
  static const String _receiptQueueBoxName = 'receipt_queue';
  static const String _draftOrdersBoxName = 'draft_orders';

  Box<HiveCartItem>? _cartBox;
  Box<HivePrescription>? _prescriptionsBox;
  Box<HiveSettings>? _settingsBox;
  Box<HiveReceiptQueue>? _receiptQueueBox;
  Box<HiveDraftOrder>? _draftOrdersBox;

  Box<HiveCartItem> get cartBox {
    if (_cartBox == null || !_cartBox!.isOpen) {
      throw StateError('Cart box not initialized. Call initHive() first.');
    }
    return _cartBox!;
  }

  Box<HivePrescription> get prescriptionsBox {
    if (_prescriptionsBox == null || !_prescriptionsBox!.isOpen) {
      throw StateError(
          'Prescriptions box not initialized. Call initHive() first.');
    }
    return _prescriptionsBox!;
  }

  Box<HiveSettings> get settingsBox {
    if (_settingsBox == null || !_settingsBox!.isOpen) {
      throw StateError(
          'Settings box not initialized. Call initHive() first.');
    }
    return _settingsBox!;
  }

  Box<HiveReceiptQueue> get receiptQueueBox {
    if (_receiptQueueBox == null || !_receiptQueueBox!.isOpen) {
      throw StateError(
          'Receipt queue box not initialized. Call initHive() first.');
    }
    return _receiptQueueBox!;
  }

  Box<HiveDraftOrder> get draftOrdersBox {
    if (_draftOrdersBox == null || !_draftOrdersBox!.isOpen) {
      throw StateError(
          'Draft orders box not initialized. Call initHive() first.');
    }
    return _draftOrdersBox!;
  }

  Future<void> initHive() async {
    await Hive.initFlutter();

    Hive.registerAdapter(HiveCartItemAdapter());
    Hive.registerAdapter(HivePrescriptionAdapter());
    Hive.registerAdapter(HiveSettingsAdapter());
    Hive.registerAdapter(HiveReceiptQueueAdapter());
    Hive.registerAdapter(HiveDraftOrderAdapter());

    _cartBox = await Hive.openBox<HiveCartItem>(_cartBoxName);
    _prescriptionsBox =
        await Hive.openBox<HivePrescription>(_prescriptionsBoxName);
    _settingsBox = await Hive.openBox<HiveSettings>(_settingsBoxName);
    _receiptQueueBox =
        await Hive.openBox<HiveReceiptQueue>(_receiptQueueBoxName);
    _draftOrdersBox =
        await Hive.openBox<HiveDraftOrder>(_draftOrdersBoxName);
  }

  // ── Cart ──────────────────────────────────────────────────────────────

  List<HiveCartItem> getCartItems() {
    return cartBox.values.toList();
  }

  Future<void> addToCart(HiveCartItem item) async {
    final existingKey = cartBox.keys.firstWhere(
      (key) {
        final cartItem = cartBox.get(key);
        if (cartItem == null) return false;
        return cartItem.productId == item.productId &&
            cartItem.selectedLensOptionId == item.selectedLensOptionId;
      },
      orElse: () => null,
    );

    if (existingKey != null) {
      final existing = cartBox.get(existingKey)!;
      existing.quantity += item.quantity;
      await existing.save();
    } else {
      await cartBox.add(item);
    }
  }

  Future<void> updateCartItem(int index, HiveCartItem item) async {
    await cartBox.putAt(index, item);
  }

  Future<void> updateCartItemQuantity(int index, int quantity) async {
    final item = cartBox.getAt(index);
    if (item != null) {
      item.quantity = quantity;
      await item.save();
    }
  }

  Future<void> removeFromCart(int index) async {
    await cartBox.deleteAt(index);
  }

  Future<void> clearCart() async {
    await cartBox.clear();
  }

  double getCartTotal() {
    double total = 0.0;
    for (final item in cartBox.values) {
      total += item.totalPrice;
    }
    return total;
  }

  int getCartItemCount() {
    int count = 0;
    for (final item in cartBox.values) {
      count += item.quantity;
    }
    return count;
  }

  // ── Prescriptions ────────────────────────────────────────────────────

  List<HivePrescription> getPrescriptions() {
    return prescriptionsBox.values.toList();
  }

  HivePrescription? getPrescriptionById(String id) {
    try {
      return prescriptionsBox.values.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }

  Future<void> savePrescription(HivePrescription prescription) async {
    final existingKey = prescriptionsBox.keys.firstWhere(
      (key) {
        final p = prescriptionsBox.get(key);
        return p != null && p.id == prescription.id;
      },
      orElse: () => null,
    );

    if (existingKey != null) {
      await prescriptionsBox.put(existingKey, prescription);
    } else {
      await prescriptionsBox.add(prescription);
    }
  }

  Future<void> deletePrescription(String id) async {
    final key = prescriptionsBox.keys.firstWhere(
      (key) {
        final p = prescriptionsBox.get(key);
        return p != null && p.id == id;
      },
      orElse: () => null,
    );
    if (key != null) {
      await prescriptionsBox.delete(key);
    }
  }

  // ── Settings ─────────────────────────────────────────────────────────

  HiveSettings getSettings() {
    return _settingsBox?.get('main') ?? HiveSettings();
  }

  Future<void> _saveSettings(HiveSettings settings) async {
    await settingsBox.put('main', settings);
  }

  Future<void> updateLanguage(String language) async {
    final settings = getSettings();
    settings.language = language;
    await _saveSettings(settings);
  }

  Future<void> updateTheme(String themeMode) async {
    final settings = getSettings();
    settings.themeMode = themeMode;
    await _saveSettings(settings);
  }

  Future<void> setOnboardingComplete() async {
    final settings = getSettings();
    settings.onboardingComplete = true;
    await _saveSettings(settings);
  }

  Future<void> setUserId(String? userId) async {
    final settings = getSettings();
    settings.userId = userId;
    await _saveSettings(settings);
  }

  // ── Receipt Queue ────────────────────────────────────────────────────

  Future<void> queueReceipt(HiveReceiptQueue receipt) async {
    await receiptQueueBox.add(receipt);
  }

  List<HiveReceiptQueue> getQueuedReceipts() {
    return receiptQueueBox.values
        .where((r) => !r.isPrinted)
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
  }

  Future<void> markReceiptPrinted(String orderId) async {
    for (final key in receiptQueueBox.keys) {
      final receipt = receiptQueueBox.get(key);
      if (receipt != null && receipt.orderId == orderId) {
        receipt.isPrinted = true;
        await receipt.save();
        break;
      }
    }
  }

  Future<void> clearQueue() async {
    await receiptQueueBox.clear();
  }

  // ── Draft Orders ─────────────────────────────────────────────────────

  Future<void> saveDraft(HiveDraftOrder draft) async {
    final key = draft.customerId ?? 'anonymous_${draft.createdAt.millisecondsSinceEpoch}';
    await draftOrdersBox.put(key, draft);
  }

  HiveDraftOrder? getDraft(String key) {
    return draftOrdersBox.get(key);
  }

  Future<void> deleteDraft(String key) async {
    await draftOrdersBox.delete(key);
  }

  List<HiveDraftOrder> getAllDrafts() {
    return draftOrdersBox.values.toList();
  }

  // ── Cleanup ──────────────────────────────────────────────────────────

  Future<void> closeAllBoxes() async {
    await _cartBox?.close();
    await _prescriptionsBox?.close();
    await _settingsBox?.close();
    await _receiptQueueBox?.close();
    await _draftOrdersBox?.close();
  }

  Future<void> deleteAllData() async {
    await clearCart();
    await prescriptionsBox.clear();
    await settingsBox.clear();
    await clearQueue();
    await draftOrdersBox.clear();
  }
}
