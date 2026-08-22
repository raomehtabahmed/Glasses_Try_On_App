// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$currentUserHash() => r'd9c2b22a12716659737e08d28da4a1cf30a7b977';

/// See also [currentUser].
@ProviderFor(currentUser)
final currentUserProvider = AutoDisposeStreamProvider<UserModel?>.internal(
  currentUser,
  name: r'currentUserProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$currentUserHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentUserRef = AutoDisposeStreamProviderRef<UserModel?>;
String _$currentUserRoleHash() => r'34566f6c7232e294bbdd0ed49d0bffe4bdc33094';

/// See also [currentUserRole].
@ProviderFor(currentUserRole)
final currentUserRoleProvider = AutoDisposeProvider<String?>.internal(
  currentUserRole,
  name: r'currentUserRoleProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentUserRoleHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef CurrentUserRoleRef = AutoDisposeProviderRef<String?>;
String _$isConnectedHash() => r'9cd0dfb2ad9203fef0e749773958fb91186ded1f';

/// See also [isConnected].
@ProviderFor(isConnected)
final isConnectedProvider = AutoDisposeStreamProvider<bool>.internal(
  isConnected,
  name: r'isConnectedProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$isConnectedHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef IsConnectedRef = AutoDisposeStreamProviderRef<bool>;
String _$cartItemsHash() => r'1463817e746f025efc86c77343ca64ca2cd05605';

/// See also [CartItems].
@ProviderFor(CartItems)
final cartItemsProvider =
    AutoDisposeNotifierProvider<CartItems, List<HiveCartItem>>.internal(
  CartItems.new,
  name: r'cartItemsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$cartItemsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CartItems = AutoDisposeNotifier<List<HiveCartItem>>;
String _$appLocaleHash() => r'01659f3426178bd37b6c1f4969c0d603ee284d3c';

/// See also [AppLocale].
@ProviderFor(AppLocale)
final appLocaleProvider =
    AutoDisposeNotifierProvider<AppLocale, Locale>.internal(
  AppLocale.new,
  name: r'appLocaleProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appLocaleHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppLocale = AutoDisposeNotifier<Locale>;
String _$themeModeNotifierHash() => r'c36bf233d291d498386a99a39c78601a139ea2f1';

/// See also [ThemeModeNotifier].
@ProviderFor(ThemeModeNotifier)
final themeModeNotifierProvider =
    AutoDisposeNotifierProvider<ThemeModeNotifier, ThemeMode>.internal(
  ThemeModeNotifier.new,
  name: r'themeModeNotifierProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$themeModeNotifierHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ThemeModeNotifier = AutoDisposeNotifier<ThemeMode>;
String _$currentPageIndexHash() => r'cfbed2a422b73a5b812a43ae00f22f7430981404';

/// See also [CurrentPageIndex].
@ProviderFor(CurrentPageIndex)
final currentPageIndexProvider =
    AutoDisposeNotifierProvider<CurrentPageIndex, int>.internal(
  CurrentPageIndex.new,
  name: r'currentPageIndexProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$currentPageIndexHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CurrentPageIndex = AutoDisposeNotifier<int>;
String _$searchQueryHash() => r'ea232621ea741ba31e519bb914fa6eb4ed46e9a3';

/// See also [SearchQuery].
@ProviderFor(SearchQuery)
final searchQueryProvider =
    AutoDisposeNotifierProvider<SearchQuery, String>.internal(
  SearchQuery.new,
  name: r'searchQueryProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$searchQueryHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SearchQuery = AutoDisposeNotifier<String>;
String _$prescriptionsHash() => r'8648779480c32af3956cb9524b164e7d1f958884';

/// See also [Prescriptions].
@ProviderFor(Prescriptions)
final prescriptionsProvider =
    AutoDisposeNotifierProvider<Prescriptions, List<HivePrescription>>.internal(
  Prescriptions.new,
  name: r'prescriptionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$prescriptionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$Prescriptions = AutoDisposeNotifier<List<HivePrescription>>;
String _$appSettingsHash() => r'9f57ce7911c8a3e103211f2157c4eb9152254db4';

/// See also [AppSettings].
@ProviderFor(AppSettings)
final appSettingsProvider =
    AutoDisposeNotifierProvider<AppSettings, HiveSettings>.internal(
  AppSettings.new,
  name: r'appSettingsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$appSettingsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$AppSettings = AutoDisposeNotifier<HiveSettings>;
String _$receiptQueueHash() => r'b36a231c08bf8c934a92c296a0d7b12b7b2e51b9';

/// See also [ReceiptQueue].
@ProviderFor(ReceiptQueue)
final receiptQueueProvider =
    AutoDisposeNotifierProvider<ReceiptQueue, List<HiveReceiptQueue>>.internal(
  ReceiptQueue.new,
  name: r'receiptQueueProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$receiptQueueHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ReceiptQueue = AutoDisposeNotifier<List<HiveReceiptQueue>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
