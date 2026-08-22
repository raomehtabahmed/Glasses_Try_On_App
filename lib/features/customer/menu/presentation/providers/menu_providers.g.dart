// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'menu_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$userProfileHash() => r'37312691439ab4b7263852991463e66fbe485aa8';

/// See also [userProfile].
@ProviderFor(userProfile)
final userProfileProvider = AutoDisposeStreamProvider<UserModel?>.internal(
  userProfile,
  name: r'userProfileProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$userProfileHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef UserProfileRef = AutoDisposeStreamProviderRef<UserModel?>;
String _$faqListHash() => r'8bbbce235d75543e79c2e3cd3057d6e16c2f3a17';

/// See also [faqList].
@ProviderFor(faqList)
final faqListProvider = AutoDisposeProvider<List<Map<String, String>>>.internal(
  faqList,
  name: r'faqListProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$faqListHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef FaqListRef = AutoDisposeProviderRef<List<Map<String, String>>>;
String _$disputeReasonsHash() => r'78f63e788bd1df087259c500cc44326d0103b104';

/// See also [disputeReasons].
@ProviderFor(disputeReasons)
final disputeReasonsProvider =
    AutoDisposeProvider<List<Map<String, String>>>.internal(
  disputeReasons,
  name: r'disputeReasonsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$disputeReasonsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef DisputeReasonsRef = AutoDisposeProviderRef<List<Map<String, String>>>;
String _$updateProfileHash() => r'42832a464b614c9764fffc8e38e86f1f773e169c';

/// See also [UpdateProfile].
@ProviderFor(UpdateProfile)
final updateProfileProvider =
    AutoDisposeAsyncNotifierProvider<UpdateProfile, void>.internal(
  UpdateProfile.new,
  name: r'updateProfileProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$updateProfileHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$UpdateProfile = AutoDisposeAsyncNotifier<void>;
String _$deleteAccountHash() => r'048b3756f0259d8c359af23dd1743fee8a45b8d6';

/// See also [DeleteAccount].
@ProviderFor(DeleteAccount)
final deleteAccountProvider =
    AutoDisposeAsyncNotifierProvider<DeleteAccount, void>.internal(
  DeleteAccount.new,
  name: r'deleteAccountProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$deleteAccountHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DeleteAccount = AutoDisposeAsyncNotifier<void>;
String _$pushNotificationsEnabledHash() =>
    r'244d2bfaa9b7c2375fc03f689e4ac56b54563f7f';

/// See also [PushNotificationsEnabled].
@ProviderFor(PushNotificationsEnabled)
final pushNotificationsEnabledProvider =
    AutoDisposeNotifierProvider<PushNotificationsEnabled, bool>.internal(
  PushNotificationsEnabled.new,
  name: r'pushNotificationsEnabledProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$pushNotificationsEnabledHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PushNotificationsEnabled = AutoDisposeNotifier<bool>;
String _$disputeImagesHash() => r'322fe37bbfe4f0e98b037664af830ad55fc7d1a4';

/// See also [DisputeImages].
@ProviderFor(DisputeImages)
final disputeImagesProvider =
    AutoDisposeNotifierProvider<DisputeImages, List<String>>.internal(
  DisputeImages.new,
  name: r'disputeImagesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$disputeImagesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$DisputeImages = AutoDisposeNotifier<List<String>>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member
