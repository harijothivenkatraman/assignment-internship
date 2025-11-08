import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/dashboard/dashboard_controller.dart';

class StepCounterScreen extends StatelessWidget {
  final DashboardController controller = Get.find<DashboardController>();

  StepCounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Live Step Counter"),
        backgroundColor: Colors.deepPurpleAccent,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Current Status",
              style: Get.textTheme.titleLarge?.copyWith(color: Colors.white70),
            ),
            Obx(
                  () => Text(
                controller.pedestrianStatus.capitalizeFirst ?? "Unknown",
                style: Get.textTheme.headlineMedium?.copyWith(
                  color: Colors.deepPurpleAccent,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 40),
            Text(
              "Steps Today",
              style: Get.textTheme.titleLarge?.copyWith(color: Colors.white70),
            ),
            Obx(
                  () => Text(
                controller.steps.toString(),
                style: Get.textTheme.displayLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}