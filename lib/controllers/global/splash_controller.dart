import 'package:get/get.dart';
import '../../routes/app_routes.dart';
import 'auth_controller.dart';

class SplashController extends GetxController {
  @override
  void onReady() {
    super.onReady();
    _checkAuth();
  }

  void _checkAuth() {

    Future.delayed(const Duration(seconds: 2), () {

      if (Get.currentRoute == AppRoutes.SPLASH) {

      }
    });
  }
}