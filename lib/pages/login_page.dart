import 'package:material_ui/material_ui.dart';
import '../widgets/button.dart';
import '../widgets/textfield.dart';
import 'dashboard_page.dart';
import 'signup_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String errorText = "";

  void handleSignIn() {
    if (emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      setState(() {
        errorText = "Please enter email and password";
      });
      return;
    }

    setState(() {
      errorText = "";
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F5EF),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            children: [
              const SizedBox(height: 16),

              // Top Brand Header
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.landscape, color: Color(0xFF245B45), size: 28),
                  SizedBox(width: 8),
                  Text(
                    "GHUMANTE",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF245B45),
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // Centered Title + Divider
              const Text(
                "Sign in",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2923),
                ),
              ),
              const SizedBox(height: 12),
              Divider(color: Colors.grey.shade300, thickness: 1),
              const SizedBox(height: 20),

              AppTextField(
                controller: emailController,
                topLabel: "Email",
                hintText: "you@example.com",
                prefixIcon: Icons.mail_outline,
              ),

              const SizedBox(height: 16),

              AppTextField(
                controller: passwordController,
                topLabel: "Password",
                hintText: "Password",
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 8),

              // Placeholder Forgot password text (no action yet)
              const Align(
                alignment: Alignment.centerRight,
                child: Text(
                  "Forgot password?",
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF557565),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              if (errorText.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(errorText, style: const TextStyle(color: Colors.red)),
              ],

              const SizedBox(height: 20),

              AppButton(text: "Sign in", onPressed: handleSignIn),

              const Spacer(),

              // Bottom Switch Link (pushReplacement = no back button on Sign Up)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("New to Ghumante? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignupPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF245B45),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}