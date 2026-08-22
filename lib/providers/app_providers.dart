import 'dart:async';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../data/models/hive_models.dart';
import '../data/services/hive_service.dart';

part 'app_providers.g.dart';

// ── User Model ────────────────────────────────────────────────────────

class UserModel {
  final String id;
  final String email;
  final String displayName;
  final String? photoUrl;
  final String role;
  final DateTime? createdAt;

  const UserModel({
    required this.id,
    required this.email,
    required this.displayName,
    this.photoUrl,
    this.role = 'customer',
    this.createdAt,
  });

  UserModel copyWith({
    String? id,
    String? email,
    String? displayName,
    String? photoUrl,
    String? role,
    DateTime? createdAt,
  }) {
    return UserModel(
      id: id ?? this.id,
      email: email ?? this.email,
      displayName: displayName ?? this.displayName,
      photoUrl: photoUrl ?? this.photoUrl,
      role: role ?? this.role,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

// ── Current User ──────────────────────────────────────────────────────

@riverpod
Stream<UserModel?> currentUser(CurrentUserRef ref) {
  final hive = HiveService.instance;
  final userId = hive.getSettings().userId;

  if (userId == null) {
    return Stream.value(null);
  }

  final controller = StreamController<UserModel?>();

  controller.add(
    UserModel(
      id: userId,
      email: 'user@example.com',
      displayName: 'User',
      role: 'customer',
    ),
  );

  ref.onDispose(() {
    controller.close();
  });

  return controller.stream;
}

@riverpod
String? currentUserRole(CurrentUserRoleRef ref) {
  final userAsync = ref.watch(currentUserProvider);
  return userAsync.whenOrNull(
    data: (user) => user?.role,
  );
}

// ── Cart ──────────────────────────────────────────────────────────────

@riverpod
class CartItems extends _$CartItems {
  @override
  List<HiveCartItem> build() {
    return HiveService.instance.getCartItems();
  }

  Future<void> addItem(HiveCartItem item) async {
    await HiveService.instance.addToCart(item);
    state = HiveService.instance.getCartItems();
  }

  Future<void> updateItem(int index, HiveCartItem item) async {
    await HiveService.instance.updateCartItem(index, item);
    state = HiveService.instance.getCartItems();
  }

  Future<void> updateQuantity(int index, int quantity) async {
    await HiveService.instance.updateCartItemQuantity(index, quantity);
    state = HiveService.instance.getCartItems();
  }

  Future<void> removeItem(int index) async {
    await HiveService.instance.removeFromCart(index);
    state = HiveService.instance.getCartItems();
  }

  Future<void> clear() async {
    await HiveService.instance.clearCart();
    state = [];
  }

  double get total => HiveService.instance.getCartTotal();

  int get itemCount => HiveService.instance.getCartItemCount();
}

// ── Locale ────────────────────────────────────────────────────────────

@riverpod
class AppLocale extends _$AppLocale {
  @override
  Locale build() {
    final settings = HiveService.instance.getSettings();
    return _localeFromCode(settings.language);
  }

  Future<void> setLocale(String languageCode) async {
    await HiveService.instance.updateLanguage(languageCode);
    state = _localeFromCode(languageCode);
  }

  Locale _localeFromCode(String code) {
    final parts = code.split('_');
    if (parts.length == 2) {
      return Locale(parts[0], parts[1]);
    }
    return Locale(code);
  }
}

// ── Theme ─────────────────────────────────────────────────────────────

@riverpod
class ThemeModeNotifier extends _$ThemeModeNotifier {
  @override
  ThemeMode build() {
    final settings = HiveService.instance.getSettings();
    return _themeModeFromString(settings.themeMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    await HiveService.instance.updateTheme(_themeModeToString(mode));
    state = mode;
  }

  ThemeMode _themeModeFromString(String value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }

  String _themeModeToString(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }
}

// ── Connectivity ──────────────────────────────────────────────────────

@riverpod
Stream<bool> isConnected(IsConnectedRef ref) async* {
  final connectivity = Connectivity();

  final result = await connectivity.checkConnectivity();
  yield result != ConnectivityResult.none;

  await for (final result in connectivity.onConnectivityChanged) {
    yield result != ConnectivityResult.none;
  }
}

// ── Navigation ────────────────────────────────────────────────────────

@riverpod
class CurrentPageIndex extends _$CurrentPageIndex {
  @override
  int build() => 0;

  void setPage(int index) {
    state = index;
  }
}

// ── Search ────────────────────────────────────────────────────────────

@riverpod
class SearchQuery extends _$SearchQuery {
  @override
  String build() => '';

  void setQuery(String query) {
    state = query;
  }

  void clearQuery() {
    state = '';
  }
}

// ── Prescriptions ─────────────────────────────────────────────────────

@riverpod
class Prescriptions extends _$Prescriptions {
  @override
  List<HivePrescription> build() {
    return HiveService.instance.getPrescriptions();
  }

  Future<void> save(HivePrescription prescription) async {
    await HiveService.instance.savePrescription(prescription);
    state = HiveService.instance.getPrescriptions();
  }

  Future<void> delete(String id) async {
    await HiveService.instance.deletePrescription(id);
    state = HiveService.instance.getPrescriptions();
  }

  HivePrescription? getById(String id) {
    try {
      return state.firstWhere((p) => p.id == id);
    } catch (_) {
      return null;
    }
  }
}

// ── Settings ──────────────────────────────────────────────────────────

@riverpod
class AppSettings extends _$AppSettings {
  @override
  HiveSettings build() {
    return HiveService.instance.getSettings();
  }

  Future<void> updateLanguage(String language) async {
    await HiveService.instance.updateLanguage(language);
    state = HiveService.instance.getSettings();
  }

  Future<void> updateTheme(String themeMode) async {
    await HiveService.instance.updateTheme(themeMode);
    state = HiveService.instance.getSettings();
  }

  Future<void> completeOnboarding() async {
    await HiveService.instance.setOnboardingComplete();
    state = HiveService.instance.getSettings();
  }

  Future<void> setUserId(String? userId) async {
    await HiveService.instance.setUserId(userId);
    state = HiveService.instance.getSettings();
  }
}

// ── Receipt Queue ─────────────────────────────────────────────────────

@riverpod
class ReceiptQueue extends _$ReceiptQueue {
  @override
  List<HiveReceiptQueue> build() {
    return HiveService.instance.getQueuedReceipts();
  }

  Future<void> queue(HiveReceiptQueue receipt) async {
    await HiveService.instance.queueReceipt(receipt);
    state = HiveService.instance.getQueuedReceipts();
  }

  Future<void> markPrinted(String orderId) async {
    await HiveService.instance.markReceiptPrinted(orderId);
    state = HiveService.instance.getQueuedReceipts();
  }

  Future<void> clear() async {
    await HiveService.instance.clearQueue();
    state = [];
  }
}
