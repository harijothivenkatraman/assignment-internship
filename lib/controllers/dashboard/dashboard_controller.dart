import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pedometer/pedometer.dart';
import 'dart:async';

import '../global/auth_controller.dart';

class DashboardController extends GetxController {
  final AuthController _authController = Get.find<AuthController>();

  // --- Step Counter Logic ---
  late Stream<StepCount> _stepCountStream;
  late Stream<PedestrianStatus> _pedestrianStatusStream;

  final RxString _status = 'stopped'.obs;
  final RxInt _steps = 0.obs;

  String get pedestrianStatus => _status.value;
  int get steps => _steps.value;

  // --- Overall Data (Placeholders) ---
  final RxInt overallRunningSteps = 12050.obs; // Placeholder
  final RxInt overallWalkingSteps = 45020.obs; // Placeholder

  @override
  void onInit() {
    super.onInit();
    initPlatformState();
  }

  void onStepCount(StepCount event) {
    _steps.value = event.steps;
  }

  void onPedestrianStatusChanged(PedestrianStatus event) {
    _status.value = event.status;
  }

  void onPedestrianStatusError(error) {
    _status.value = 'Pedestrian Status not available';
  }

  void onStepCountError(error) {
    _steps.value = -1; // Indicate error
  }

  void initPlatformState() {
    _pedestrianStatusStream = Pedometer.pedestrianStatusStream;
    _pedestrianStatusStream
        .listen(onPedestrianStatusChanged)
        .onError(onPedestrianStatusError);

    _stepCountStream = Pedometer.stepCountStream;
    _stepCountStream.listen(onStepCount).onError(onStepCountError);
  }

  // --- Logout Logic ---
  void showLogoutDialog() {
    Get.defaultDialog(
      title: "Confirm Logout",
      middleText: "Are you sure you want to log out?",
      backgroundColor: Colors.grey[850],
      titleStyle: const TextStyle(color: Colors.white),
      middleTextStyle: const TextStyle(color: Colors.white70),
      confirm: TextButton(
        onPressed: () {
          Get.back(); // Close dialog
          _authController.signOut();
        },
        child: const Text("Logout", style: TextStyle(color: Colors.redAccent)),
      ),
      cancel: TextButton(
        onPressed: () {
          Get.back(); // Close dialog
        },
        child: Text("Cancel", style: TextStyle(color: Colors.grey[400])),
      ),
    );
  }

  String get userEmail => _authController.user?.email ?? "No Email";
}