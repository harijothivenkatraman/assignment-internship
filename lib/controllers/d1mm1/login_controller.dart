import 'package:get/get.dart';
import '../global/auth_controller.dart';

class LoginController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  // Loading state for the button
  final RxBool isLoading = false.obs;

  Future<void> loginWithGoogle() async {
    isLoading.value = true;
    try {
      await _authController.signInWithGoogle();
      // On success, the AuthController's stream will redirect
    } catch (e) {
      // Error is handled in AuthController's method
      // We just need to stop loading
    } finally {
      isLoading.value = false;
    }
  }
}