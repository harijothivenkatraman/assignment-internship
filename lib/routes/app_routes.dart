import 'package:get/get.dart';

import '../controllers/d1mm1/login_controller.dart';
import '../controllers/dashboard/dashboard_controller.dart';
import '../controllers/global/splash_controller.dart';
import '../screens/dashboard/dashboard_screen.dart';
import '../screens/login/login_screen.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/step_counter_screen.dart';

// Class to hold all static route names
class AppRoutes {
  static const SPLASH = '/';
  static const LOGIN = '/login';
  static const DASHBOARD = '/dashboard';
  static const STEP_COUNTER = '/step_counter';
}

// Class to define the GetPage routes
class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => SplashScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SplashController>(() => SplashController());
      }),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => LoginScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<LoginController>(() => LoginController());
      }),
    ),
    GetPage(
      name: AppRoutes.DASHBOARD,
      page: () => DashboardScreen(),
      binding: BindingsBuilder(() {
        Get.lazyPut<DashboardController>(() => DashboardController());
      }),
    ),
    GetPage(
      name: AppRoutes.STEP_COUNTER,
      page: () => StepCounterScreen(),

    ),
  ];
}