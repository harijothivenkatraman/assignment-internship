import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

import '../../repositories/auth/auth_repository.dart';
import '../../routes/app_routes.dart';

class AuthController extends GetxController {
  final AuthRepository _repository = AuthRepository();
  final Rx<User?> _firebaseUser = Rx<User?>(null);

  // Getter to easily check login status
  bool get isLogged => _firebaseUser.value != null;
  User? get user => _firebaseUser.value;

  @override
  void onReady() {
    super.onReady();
    // Bind the user state to Firebase auth state changes
    _firebaseUser.bindStream(_repository.getAuthStateStream());
    // This listener handles automatic redirection
    ever(_firebaseUser, _setInitialScreen);
  }

  _setInitialScreen(User? user) {
    if (user == null) {
      // If user is logged out, go to Login screen
      if (Get.currentRoute != AppRoutes.LOGIN) {
        Get.offAllNamed(AppRoutes.LOGIN);
      }
    } else {
      // If user is logged in, go to Dashboard
      if (Get.currentRoute != AppRoutes.DASHBOARD) {
        Get.offAllNamed(AppRoutes.DASHBOARD);
      }
    }
  }

  Future<void> signInWithGoogle() async {
    try {
      final user = await _repository.signInWithGoogle();
      if (user != null) {
        Get.snackbar(
          "Login Success",
          "User verified successfully",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Get.theme.colorScheme.secondary,
          colorText: Get.theme.colorScheme.onSecondary,
        );
        // Redirection is handled by the `ever` listener
      }
    } catch (e) {
      Get.snackbar(
        "Login Failed",
        "An error occurred during sign-in: ${e.toString()}",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Get.theme.colorScheme.error,
        colorText: Get.theme.colorScheme.onError,
      );
    }
  }

  Future<void> signOut() async {
    try {
      await _repository.signOut();
      // Redirection is handled by the `ever` listener
    } catch (e) {
      Get.snackbar(
        "Logout Failed",
        e.toString(),
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }
}