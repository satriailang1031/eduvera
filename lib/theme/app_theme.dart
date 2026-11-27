import 'package:material_ui/material_ui.dart';

class AppTheme {
  static const Color deepNavy = Color(0xFF0A1128);
  static const Color electricBlue = Color(0xFF4F46E5);
  static const Color softGray = Color(0xFFF4F6F8);
  static const Color surfaceWhite = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1E293B);
  static const Color textMuted = Color(0xFF64748B);

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: softGray,
      primaryColor: electricBlue,
      colorScheme: ColorScheme.fromSeed(
        seedColor: electricBlue,
        primary: electricBlue,
        surface: surfaceWhite,
        onSurface: textDark,
      ),
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: surfaceWhite,
        foregroundColor: textDark,
        elevation: 0,
        centerTitle: false,
      ),
    );
  }
}
