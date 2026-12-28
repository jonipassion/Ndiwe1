import 'package:material_ui/material_ui.dart';

class NdiweColors {
  static const Color deepPlum = Color(0xFF3D1338);
  static const Color coralRose = Color(0xFFE85D75);
  static const Color warmCream = Color(0xFFFAF6F2);
  static const Color gold = Color(0xFFD4AF37);
  static const Color ink = Color(0xFF231120);
  static const Color mutedInk = Color(0xFF6B5366);
}

class NdiweTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: NdiweColors.deepPlum,
      primary: NdiweColors.deepPlum,
      secondary: NdiweColors.coralRose,
      tertiary: NdiweColors.gold,
      surface: NdiweColors.warmCream,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: NdiweColors.warmCream,
      appBarTheme: const AppBarThemeData(
        backgroundColor: NdiweColors.warmCream,
        foregroundColor: NdiweColors.deepPlum,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(
            color: NdiweColors.deepPlum.withValues(alpha: 0.08),
          ),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: NdiweColors.coralRose.withValues(alpha: 0.16),
        labelTextStyle: WidgetStateProperty.resolveWith<TextStyle?>((states) {
          final isSelected = states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            color: isSelected ? NdiweColors.deepPlum : NdiweColors.mutedInk,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith<IconThemeData?>((states) {
          final isSelected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: isSelected ? NdiweColors.deepPlum : NdiweColors.mutedInk,
          );
        }),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: NdiweColors.deepPlum,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
        ),
      ),
    );
  }
}
