import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:eyewear_shop/data/models/user_model.dart';
import 'package:eyewear_shop/data/services/auth_service.dart';
import 'package:eyewear_shop/data/services/hive_service.dart';

final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService();
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final authService = ref.watch(authServiceProvider);
  return AuthRepository(authService);
});

final authStateProvider = StreamProvider<User?>((ref) {
  return FirebaseAuth.instance.authStateChanges();
});

final currentUserModelProvider = FutureProvider<UserModel?>((ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.valueOrNull;
  if (user == null) return null;
  try {
    final doc = await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .get();
    if (!doc.exists) return null;
    return UserModel.fromJson(doc.data()!);
  } catch (_) {
    return null;
  }
});

final isOnboardingCompleteProvider = Provider<bool>((ref) {
  final settings = HiveService.instance.getSettings();
  return settings.onboardingComplete;
});

final authControllerProvider =
    NotifierProvider<AuthController, AuthControllerState>(() {
  return AuthController();
});

class AuthControllerState {
  final bool isLoading;
  final String? error;
  final String? verificationId;
  final bool otpSent;
  final bool isAuthenticated;

  const AuthControllerState({
    this.isLoading = false,
    this.error,
    this.verificationId,
    this.otpSent = false,
    this.isAuthenticated = false,
  });

  AuthControllerState copyWith({
    bool? isLoading,
    String? error,
    String? verificationId,
    bool? otpSent,
    bool? isAuthenticated,
  }) {
    return AuthControllerState(
      isLoading: isLoading ?? this.isLoading,
      error: error,
      verificationId: verificationId ?? this.verificationId,
      otpSent: otpSent ?? this.otpSent,
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
    );
  }
}

class AuthController extends Notifier<AuthControllerState> {
  @override
  AuthControllerState build() {
    final user = FirebaseAuth.instance.currentUser;
    return AuthControllerState(isAuthenticated: user != null);
  }

  Future<void> signInWithPhone({
    required String phoneNumber,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await FirebaseAuth.instance.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          try {
            await FirebaseAuth.instance.signInWithCredential(credential);
            state = state.copyWith(
              isLoading: false,
              isAuthenticated: true,
            );
          } catch (e) {
            state = state.copyWith(
              isLoading: false,
              error: e.toString(),
            );
          }
        },
        verificationFailed: (FirebaseAuthException e) {
          state = state.copyWith(
            isLoading: false,
            error: e.message ?? 'Verification failed',
          );
        },
        codeSent: (String verificationId, int? resendToken) {
          state = state.copyWith(
            isLoading: false,
            verificationId: verificationId,
            otpSent: true,
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          state = state.copyWith(verificationId: verificationId);
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> verifyOtp(String smsCode) async {
    if (state.verificationId == null) {
      state = state.copyWith(error: 'No verification ID available');
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: state.verificationId!,
        smsCode: smsCode,
      );
      await FirebaseAuth.instance.signInWithCredential(credential);
      state = state.copyWith(
        isLoading: false,
        isAuthenticated: true,
        otpSent: false,
        verificationId: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> signOut() async {
    state = state.copyWith(isLoading: true);
    try {
      await FirebaseAuth.instance.signOut();
      await HiveService.instance.setUserId(null);
      state = const AuthControllerState();
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> setRole({
    required String uid,
    required String role,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).set(
        {
          'role': role,
          'updatedAt': FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
      await HiveService.instance.setUserId(uid);
      state = state.copyWith(isLoading: false);
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> completeOnboarding() async {
    await HiveService.instance.setOnboardingComplete();
  }

  bool isOnboardingComplete() {
    final settings = HiveService.instance.getSettings();
    return settings.onboardingComplete;
  }

  void resetError() {
    state = state.copyWith(error: null);
  }
}

class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<void> signInWithPhone({
    required String phoneNumber,
    required PhoneVerificationCompleted verificationCompleted,
    required PhoneVerificationFailed verificationFailed,
    required PhoneCodeSent codeSent,
    required PhoneCodeAutoRetrievalTimeout codeAutoRetrievalTimeout,
  }) async {
    await _authService.signInWithPhone(
      phoneNumber: phoneNumber,
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  Future<void> verifyOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    await _authService.verifyOTP(
      verificationId: verificationId,
      smsCode: smsCode,
    );
  }

  Future<void> signOut() async {
    await _authService.signOut();
  }

  Future<UserModel?> getCurrentUserModel() async {
    final user = _authService.getCurrentUser();
    if (user == null) return null;
    try {
      return await _authService.getUserData(user.uid);
    } catch (_) {
      return null;
    }
  }

  Future<void> setRole({
    required String uid,
    required String role,
  }) async {
    await _authService.saveUserData(
      UserModel(
        uid: uid,
        name: '',
        phone: '',
        email: '',
        role: role,
        preferredLanguage: 'en',
        themeMode: 'system',
      ),
    );
  }
}
