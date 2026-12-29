import 'package:material_ui/material_ui.dart';
ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF245B45),
      primary: const Color(0xFF245B45),
      surface: const Color(0xFFF0F5EF),
    ),
    scaffoldBackgroundColor: const Color(0xFFF0F5EF),
    fontFamily: 'CalSans',
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF245B45),
        foregroundColor: Colors.white,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        textStyle: const TextStyle(
          fontFamily: 'CalSans',
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      elevation: 2,
      backgroundColor: Color(0xFF245B45),
      foregroundColor: Colors.white,
      shadowColor: Colors.black26,
      titleTextStyle: TextStyle(
        fontFamily: 'CalSans',
        fontSize: 18,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      type: BottomNavigationBarType.fixed,
      backgroundColor: Colors.white,
      selectedItemColor: Color(0xFF245B45),
      unselectedItemColor: Color(0xFF6B7A73),
      elevation: 8,
      selectedLabelStyle: TextStyle(
        fontFamily: 'CalSans',
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelStyle: TextStyle(
        fontFamily: 'CalSans',
        fontSize: 12,
      ),
    ),
  );
}