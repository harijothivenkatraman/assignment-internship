import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/global/splash_controller.dart';
import '../../shared/widgets/gradient_text.dart';

class SplashScreen extends StatelessWidget {
  // You can interact with the controller, though for this
  // screen, it's mostly automatic.
  final SplashController controller = Get.find<SplashController>();

  SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFF1a1a1a),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GradientText(
              'FitX',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
              gradient: LinearGradient(
                colors: [
                  Colors.deepPurpleAccent,
                  Colors.purpleAccent,
                  Colors.pinkAccent,
                ],
              ),
            ),
            SizedBox(height: 20),
            CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(Colors.deepPurpleAccent),
            ),
          ],
        ),
      ),
    );
  }
}