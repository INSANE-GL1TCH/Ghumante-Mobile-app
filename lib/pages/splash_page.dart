import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState() {
    super.initState();

    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const OnboardingPage()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F5EF),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // App Logo
              Container(
                height: 120,
                width: 120,
                decoration: BoxDecoration(
                  color: const Color(0xFF245B45),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.landscape,
                  color: Colors.white,
                  size: 75,
                ),
              ),

              const SizedBox(height: 25),

              // App Name
              const Text(
                "GHUMANTE",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245B45),
                  letterSpacing: 3,
                ),
              ),

              const SizedBox(height: 10),

              // Tagline
              const Text(
                "Discover Nepal, Your Way.",
                style: TextStyle(
                  fontSize: 16,
                  color: Color(0xFF557565),
                ),
              ),

              const SizedBox(height: 50),

              // Loading Indicator
              const CircularProgressIndicator(
                color: Color(0xFF245B45),
              ),
            ],
          ),
        ),
      ),
    );
  }
}