import 'package:eyewear_shop/data/models/user_model.dart';
import 'package:eyewear_shop/data/services/auth_service.dart';

class AuthRepository {
  final AuthService _authService;

  AuthRepository(this._authService);

  Future<void> signInWithPhone({
    required String phoneNumber,
    required dynamic verificationCompleted,
    required dynamic verificationFailed,
    required dynamic codeSent,
    required dynamic codeAutoRetrievalTimeout,
  }) async {
    await _authService.signInWithPhone(
      phoneNumber: phoneNumber,
      verificationCompleted: verificationCompleted,
      verificationFailed: verificationFailed,
      codeSent: codeSent,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
    );
  }

  Future<dynamic> verifyOTP({
    required String verificationId,
    required String smsCode,
  }) async {
    return await _authService.verifyOTP(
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
    } catch (e) {
      return UserModel(
        uid: user.uid,
        name: user.displayName ?? '',
        phone: user.phoneNumber ?? '',
        email: user.email ?? '',
        role: 'customer',
        preferredLanguage: 'en',
        themeMode: 'system',
        createdAt: DateTime.now(),
      );
    }
  }

  Future<void> updateUserProfile({
    String? displayName,
    String? photoURL,
  }) async {
    await _authService.updateProfile(
      displayName: displayName,
      photoURL: photoURL,
    );

    final user = _authService.getCurrentUser();
    if (user != null && displayName != null) {
      final userModel = await _authService.getUserData(user.uid);
      await _authService.saveUserData(
        userModel.copyWith(name: displayName, profileImage: photoURL),
      );
    }
  }

  bool get isAdmin {
    final user = _authService.getCurrentUser();
    if (user == null) return false;
    return false;
  }

  Future<bool> checkIsAdmin() async {
    final user = _authService.getCurrentUser();
    if (user == null) return false;
    final role = await _authService.getUserRole(user.uid);
    return role == 'admin';
  }
}
