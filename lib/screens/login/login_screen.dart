import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../controllers/d1mm1/login_controller.dart';
import '../../shared/widgets/gradient_text.dart';


class LoginScreen extends StatelessWidget {
  final LoginController controller = Get.find<LoginController>();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF1a1a1a),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.fitness_center,
                size: 100,
                color: Colors.deepPurpleAccent,
              ),
              const SizedBox(height: 20),
              GradientText(
                "Welcome to FitX",
                style: Get.textTheme.headlineMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ), gradient: LinearGradient(
                colors: [
                  Colors.deepPurpleAccent,
                  Colors.purpleAccent,
                  Colors.pinkAccent,
                ],
              ),
              ),
              const SizedBox(height: 10),
              Text(
                "Sign in to continue",
                style: Get.textTheme.titleMedium?.copyWith(color: Colors.white70),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 50),
              Obx(() {
                if (controller.isLoading.value) {
                  return const CircularProgressIndicator();
                }
                return ElevatedButton(
                  onPressed: () {
                    controller.loginWithGoogle();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Using a simple asset name.
                      // Make sure to add a 'assets/google_logo.png' to your project
                      // or use a package like `font_awesome_flutter`
                      Image.network(
                        'http://pngimg.com/uploads/google/google_PNG19635.png',
                        height: 24.0,
                        // Add errorBuilder for robustness
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(Icons.login, size: 24); // Fallback icon
                        },
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        "Sign in with Google",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}