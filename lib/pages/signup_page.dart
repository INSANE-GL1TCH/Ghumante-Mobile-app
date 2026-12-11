import 'package:material_ui/material_ui.dart';
import '../widgets/button.dart';
import '../widgets/textfield.dart';
import 'login_page.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  String role = "Traveller";
  bool agreeTerms = false;
  String errorText = "";

  void handleSignup() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      setState(() {
        errorText = "Fill all fields (please fill all the value)";
      });
      return;
    }

    if (!agreeTerms) {
      setState(() {
        errorText = "Please agree to the terms to continue";
      });
      return;
    }

    setState(() {
      errorText = "";
    });

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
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
              const SizedBox(height: 12),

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

              const SizedBox(height: 24),

              // Centered Title + Divider
              const Text(
                "Create account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E2923),
                ),
              ),
              const SizedBox(height: 10),
              Divider(color: Colors.grey.shade300, thickness: 1),
              const SizedBox(height: 16),

              AppTextField(
                controller: nameController,
                topLabel: "Full name",
                hintText: "Your name",
                prefixIcon: Icons.person_outline,
              ),

              const SizedBox(height: 14),

              AppTextField(
                controller: emailController,
                topLabel: "Email",
                hintText: "you@example.com",
                prefixIcon: Icons.mail_outline,
              ),

              const SizedBox(height: 14),

              AppTextField(
                controller: passwordController,
                topLabel: "Password",
                hintText: "Password",
                prefixIcon: Icons.lock_outline,
                isPassword: true,
              ),

              const SizedBox(height: 14),

              DropdownButtonFormField<String>(
                value: role,
                decoration: InputDecoration(
                  labelText: "Role",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 12,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                items: const [
                  DropdownMenuItem(value: "Traveller", child: Text("Traveller")),
                  DropdownMenuItem(value: "Admin", child: Text("Admin")),
                ],
                onChanged: (val) {
                  if (val != null) {
                    setState(() {
                      role = val;
                    });
                  }
                },
              ),

              const SizedBox(height: 8),

              Row(
                children: [
                  Checkbox(
                    value: agreeTerms,
                    activeColor: const Color(0xFF245B45),
                    onChanged: (val) {
                      setState(() {
                        agreeTerms = val ?? false;
                      });
                    },
                  ),
                  const Expanded(
                    child: Text(
                      "I agree to the Terms & Travel Guidelines",
                      style: TextStyle(fontSize: 13),
                    ),
                  ),
                ],
              ),

              if (errorText.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  errorText,
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                ),
              ],

              const SizedBox(height: 14),

              AppButton(text: "Create account", onPressed: handleSignup),

              const Spacer(),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Already have an account? "),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      "Sign in",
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