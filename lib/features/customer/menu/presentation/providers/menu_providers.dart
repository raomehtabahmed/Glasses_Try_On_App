import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:eyewear_shop/providers/app_providers.dart';
import 'package:eyewear_shop/data/services/hive_service.dart';

part 'menu_providers.g.dart';

@riverpod
Stream<UserModel?> userProfile(UserProfileRef ref) {
  return ref.watch(currentUserProvider.stream);
}

@riverpod
class UpdateProfile extends _$UpdateProfile {
  @override
  Future<void> build() async {}

  @override
  Future<bool> update(FutureOr<void> Function(void) cb, {FutureOr<void> Function(Object, StackTrace)? onError}) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await Future.delayed(const Duration(milliseconds: 600));
    });
    return state.hasValue;
  }

  Future<bool> updateProfile({
    required String name,
    required String email,
    required String phone,
    String? photoUrl,
  }) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await Future.delayed(const Duration(milliseconds: 600));
    });
    return state.hasValue;
  }
}

@riverpod
class DeleteAccount extends _$DeleteAccount {
  @override
  Future<void> build() async {}

  Future<bool> delete() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await Future.delayed(const Duration(milliseconds: 800));
      await HiveService.instance.deleteAllData();
    });
    return state.hasValue;
  }
}

@riverpod
class PushNotificationsEnabled extends _$PushNotificationsEnabled {
  @override
  bool build() => true;

  void toggle() {
    state = !state;
  }
}

@riverpod
List<Map<String, String>> faqList(FaqListRef ref) {
  return const [
    {
      'question': 'How do I upload my prescription?',
      'answer':
          'Go to My Prescriptions from the menu, tap "Add New", and either upload a photo or enter your prescription details manually.',
    },
    {
      'question': 'How does Virtual Try-On work?',
      'answer':
          'Select any frame from the shop and tap "Try On". Your camera will open and you can see how the frames look on your face in real time.',
    },
    {
      'question': 'Can I return my order?',
      'answer':
          'Yes, you can request a return within 7 days of delivery if the product is unused and in original packaging. Go to My Orders > select order > Return.',
    },
    {
      'question': 'How do I track my order?',
      'answer':
          'Go to My Orders, select your active order, and tap "Track Order" to see real-time shipping updates.',
    },
    {
      'question': 'What payment methods are accepted?',
      'answer':
          'We accept Cash on Delivery, JazzCash, EasyPaisa, SadaPay, NayaPay, bank transfers, and credit/debit cards.',
    },
    {
      'question': 'How do I raise a dispute?',
      'answer':
          'Go to Help & Support and tap "Raise Dispute". Select the relevant order and describe your issue with photos if applicable.',
    },
  ];
}

@riverpod
List<Map<String, String>> disputeReasons(DisputeReasonsRef ref) {
  return const [
    {'value': 'wrong_item', 'label': 'Wrong Item Received'},
    {'value': 'damaged', 'label': 'Item Damaged'},
    {'value': 'quality', 'label': 'Quality Issue'},
    {'value': 'prescription', 'label': 'Wrong Prescription'},
    {'value': 'late_delivery', 'label': 'Late Delivery'},
    {'value': 'other', 'label': 'Other'},
  ];
}

@riverpod
class DisputeImages extends _$DisputeImages {
  @override
  List<String> build() => [];

  void add(String path) {
    if (state.length < 3) {
      state = [...state, path];
    }
  }

  void remove(int index) {
    state = [...state]..removeAt(index);
  }

  void clear() {
    state = [];
  }
}
