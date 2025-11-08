import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../routes/app_routes.dart';

import '../../controllers/dashboard/dashboard_controller.dart';

class DashboardScreen extends StatelessWidget {
  final DashboardController controller = Get.find<DashboardController>();

  DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Dashboard (${controller.userEmail})"),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
            onPressed: () {
              controller.showLogoutDialog();
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Overall Activity",
              style: Get.textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            _buildActivityGrid(),
            const SizedBox(height: 24),
            Text(
              "Live Activity",
              style: Get.textTheme.headlineSmall?.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 16),
            _buildLiveActivityCard(context),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 16,
      mainAxisSpacing: 16,
      children: [
        Obx(() => _buildStatCard(
          "Overall Running",
          controller.overallRunningSteps.toString(),
          Icons.directions_run,
          Colors.orangeAccent,
        )),
        Obx(() => _buildStatCard(
          "Overall Walking",
          controller.overallWalkingSteps.toString(),
          Icons.directions_walk,
          Colors.greenAccent,
        )),
      ],
    );
  }

  Widget _buildLiveActivityCard(BuildContext context) {
    return Card(
      elevation: 4,
      color: Colors.grey[850],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Obx(() => _buildStatCard(
              "Today's Steps",
              controller.steps.toString(),
              Icons.watch,
              Colors.blueAccent,
              isMini: true,
            )),
            const SizedBox(height: 16),
            Obx(() => Text(
              "Status: ${controller.pedestrianStatus.capitalizeFirst}",
              style: Get.textTheme.titleMedium
                  ?.copyWith(color: Colors.white70),
            )),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Get.toNamed(AppRoutes.STEP_COUNTER);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurpleAccent,
                padding:
                const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                "Go to Live Counter",
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard(
      String title, String value, IconData icon, Color color,
      {bool isMini = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[850],
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: isMini ? 30 : 40, color: color),

          // --- THIS IS THE FIX ---
          // Use a fixed SizedBox for the mini card (in a scroll view)
          // and a Spacer for the grid view cards (which have a fixed size).
          if (isMini) const SizedBox(height: 16) else const Spacer(),

          Text(
            title,
            style: Get.textTheme.titleMedium?.copyWith(color: Colors.white70),
          ),
          SizedBox(height: isMini ? 4 : 8),
          Text(
            value,
            style: (isMini
                ? Get.textTheme.headlineMedium
                : Get.textTheme.headlineLarge)
                ?.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}