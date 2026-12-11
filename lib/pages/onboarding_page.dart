import 'package:material_ui/material_ui.dart';
import '../widgets/button.dart';
import 'login_page.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final PageController controller = PageController();
  int pageIndex = 0;

  void goToLogin() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginPage()),
    );
  }

  void nextStep() {
    if (pageIndex < 2) {
      controller.nextPage(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
      );
    } else {
      goToLogin();
    }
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
              // Skip button at top-right
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: goToLogin,
                    child: const Text(
                      "Skip",
                      style: TextStyle(
                        color: Color(0xFF245B45),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),

              Expanded(
                child: PageView(
                  controller: controller,
                  onPageChanged: (index) {
                    setState(() {
                      pageIndex = index;
                    });
                  },
                  children: const [
                    // Page 1
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.explore,
                          size: 76,
                          color: Color(0xFF245B45),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Discover Nepal",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2923),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Explore destinations that match your interests, season, and travel pace.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Color(0xFF557565)),
                        ),
                      ],
                    ),

                    // Page 2
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.account_balance_wallet,
                          size: 76,
                          color: Color(0xFF245B45),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Routes & NPR Budget",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2923),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "Plan daily stops in route order and keep track of your trip costs in NPR.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Color(0xFF557565)),
                        ),
                      ],
                    ),

                    // Page 3
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.offline_pin,
                          size: 76,
                          color: Color(0xFF245B45),
                        ),
                        SizedBox(height: 20),
                        Text(
                          "Offline Ready Trips",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E2923),
                          ),
                        ),
                        SizedBox(height: 10),
                        Text(
                          "View your saved itineraries and local notes even when signal is low.",
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 15, color: Color(0xFF557565)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Simple page indicator text
              Text(
                "Step ${pageIndex + 1} of 3",
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF557565),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 14),

              AppButton(
                text: pageIndex < 2 ? "Next" : "Get Started",
                onPressed: nextStep,
              ),
            ],
          ),
        ),
      ),
    );
  }
}