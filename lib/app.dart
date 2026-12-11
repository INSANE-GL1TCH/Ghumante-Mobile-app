import 'package:ghumnate/pages/splash_page.dart';
import 'package:material_ui/material_ui.dart';
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Ghumante',
      home: const SplashPage(),
    );
  }
}
