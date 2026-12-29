import 'package:material_ui/material_ui.dart';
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
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  String selectedRole = "Traveller";
  String errorText = "";

  void handleCreateAccount() {
    if (nameController.text.trim().isEmpty ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().length < 8 ||
        phoneController.text.trim().isEmpty ||
        addressController.text.trim().isEmpty) {
      setState(() {
        errorText =
            "Please complete all fields (password at least 8 characters)";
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

  Widget buildRolePill(String roleName) {
    final bool isSelected = selectedRole == roleName;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedRole = roleName;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFE7F0EC) : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? const Color(0xFF245B45) : Colors.grey.shade300,
            width: isSelected ? 1.4 : 1,
          ),
        ),
        child: Text(
          roleName,
          style: TextStyle(
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: isSelected ? const Color(0xFF245B45) : const Color(0xFF4A5550),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F5EF),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "GHUMANTE",
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF245B45),
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                "Create your account",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF18221D),
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                "A few details, then you're ready to explore.",
                style: TextStyle(fontSize: 14, color: Color(0xFF5A6962)),
              ),
              const SizedBox(height: 20),
              const Text(
                "Account details",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF18221D),
                ),
              ),
              const SizedBox(height: 14),

              AppTextField(
                controller: nameController,
                label: "Full name",
                hintText: "Asha Thapa",
              ),
              const SizedBox(height: 14),

              AppTextField(
                controller: emailController,
                label: "Email",
                hintText: "asha@email.com",
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),

              AppTextField(
                controller: passwordController,
                label: "Password",
                hintText: "At least 8 characters",
                isPassword: true,
              ),
              const SizedBox(height: 14),

              AppTextField(
                controller: phoneController,
                label: "Phone number",
                hintText: "98XXXXXXXX",
                keyboardType: TextInputType.phone,
              ),
              const SizedBox(height: 14),

              AppTextField(
                controller: addressController,
                label: "Address",
                hintText: "Kathmandu, Nepal",
              ),
              const SizedBox(height: 16),

              const Text(
                "Choose your role",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E2923),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  buildRolePill("Traveller"),
                  const SizedBox(width: 10),
                  buildRolePill("Admin"),
                ],
              ),
              const SizedBox(height: 6),
              const Text(
                "Admin access needs approval.",
                style: TextStyle(fontSize: 12, color: Color(0xFF6B7A73)),
              ),

              if (errorText.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  errorText,
                  style: const TextStyle(color: Colors.red, fontSize: 13),
                ),
              ],

              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: handleCreateAccount,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF245B45),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    "Create account",
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              Center(
                child: GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const LoginPage(),
                      ),
                    );
                  },
                  child: const Text.rich(
                    TextSpan(
                      text: "Already registered? ",
                      style: TextStyle(fontSize: 13, color: Color(0xFF5A6962)),
                      children: [
                        TextSpan(
                          text: "Sign in",
                          style: TextStyle(
                            color: Color(0xFF245B45),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}