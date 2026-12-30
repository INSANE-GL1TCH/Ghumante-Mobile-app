import 'package:material_ui/material_ui.dart';
import 'pages/splash_page.dart';
import 'theme/theme_data.dart';

class GhumanteApp extends StatelessWidget {
  const GhumanteApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ghumante',
      theme: getApplicationTheme(),
      home: const SplashPage(),
    );
  }
}