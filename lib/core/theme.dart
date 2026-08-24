import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  final Color background;
  final Color surface;
  final Color surfaceLight;
  final Color textPrimary;
  final Color textSecondary;
  final Color textMuted;
  final Color border;
  final Color borderLight;

  const AppColors({
    required this.background,
    required this.surface,
    required this.surfaceLight,
    required this.textPrimary,
    required this.textSecondary,
    required this.textMuted,
    required this.border,
    required this.borderLight,
  });

  static const AppColors dark = AppColors(
    background: Color(0xFF0A0A0F),
    surface: Color(0xFF12121A),
    surfaceLight: Color(0xFF1A1A24),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    textMuted: Color(0xFF64748B),
    border: Color(0xFF1E293B),
    borderLight: Color(0xFF334155),
  );

  static const AppColors light = AppColors(
    background: Color(0xFFF8FAFC),
    surface: Color(0xFFFFFFFF),
    surfaceLight: Color(0xFFF1F5F9),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    textMuted: Color(0xFF94A3B8),
    border: Color(0xFFE2E8F0),
    borderLight: Color(0xFFCBD5E1),
  );
}

class AppTheme {
  static const Color primary = Color(0xFF6366F1);
  static const Color primaryLight = Color(0xFF818CF8);
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color accent = Color(0xFFEC4899);
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  static Color background = AppColors.dark.background;
  static Color surface = AppColors.dark.surface;
  static Color surfaceLight = AppColors.dark.surfaceLight;
  static Color textPrimary = AppColors.dark.textPrimary;
  static Color textSecondary = AppColors.dark.textSecondary;
  static Color textMuted = AppColors.dark.textMuted;
  static Color border = AppColors.dark.border;
  static Color borderLight = AppColors.dark.borderLight;

  static void setTheme(bool isDark) {
    final colors = isDark ? AppColors.dark : AppColors.light;
    background = colors.background;
    surface = colors.surface;
    surfaceLight = colors.surfaceLight;
    textPrimary = colors.textPrimary;
    textSecondary = colors.textSecondary;
    textMuted = colors.textMuted;
    border = colors.border;
    borderLight = colors.borderLight;
  }

  static const List<Color> gradientPrimary = [
    Color(0xFF6366F1),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
  ];

  static const List<Color> gradientAccent = [
    Color(0xFF3B82F6),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> gradientSuccess = [
    Color(0xFF10B981),
    Color(0xFF14B8A6),
  ];

  static TextTheme textTheme(bool isDark) {
    final colors = isDark ? AppColors.dark : AppColors.light;
    return TextTheme(
      displayLarge: GoogleFonts.spaceMono(
        fontSize: 72,
        fontWeight: FontWeight.w700,
        letterSpacing: -2,
        color: colors.textPrimary,
      ),
      displayMedium: GoogleFonts.spaceMono(
        fontSize: 56,
        fontWeight: FontWeight.w700,
        letterSpacing: -1.5,
        color: colors.textPrimary,
      ),
      displaySmall: GoogleFonts.spaceMono(
        fontSize: 44,
        fontWeight: FontWeight.w600,
        letterSpacing: -1,
        color: colors.textPrimary,
      ),
      headlineLarge: GoogleFonts.spaceMono(
        fontSize: 36,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.5,
        color: colors.textPrimary,
      ),
      headlineMedium: GoogleFonts.spaceMono(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      headlineSmall: GoogleFonts.spaceMono(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      titleLarge: GoogleFonts.inter(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      titleMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      titleSmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: colors.textPrimary,
      ),
      bodyLarge: GoogleFonts.inter(
        fontSize: 18,
        fontWeight: FontWeight.w400,
        height: 1.7,
        color: colors.textSecondary,
      ),
      bodyMedium: GoogleFonts.inter(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        height: 1.6,
        color: colors.textSecondary,
      ),
      bodySmall: GoogleFonts.inter(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: colors.textSecondary,
      ),
      labelLarge: GoogleFonts.spaceMono(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        letterSpacing: 1,
        color: colors.textPrimary,
      ),
      labelMedium: GoogleFonts.spaceMono(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.8,
        color: colors.textSecondary,
      ),
      labelSmall: GoogleFonts.spaceMono(
        fontSize: 10,
        fontWeight: FontWeight.w500,
        letterSpacing: 0.5,
        color: colors.textMuted,
      ),
    );
  }

  static ThemeData darkTheme() {
    const colors = AppColors.dark;
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: colors.background,
      primaryColor: primary,
      colorScheme: ColorScheme.dark(
        primary: primary,
        secondary: secondary,
        surface: colors.surface,
        error: error,
      ),
      textTheme: textTheme(true),
      useMaterial3: true,
    );
  }

  static ThemeData lightTheme() {
    const colors = AppColors.light;
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors.background,
      primaryColor: primary,
      colorScheme: ColorScheme.light(
        primary: primary,
        secondary: secondary,
        surface: colors.surface,
        error: error,
      ),
      textTheme: textTheme(false),
      useMaterial3: true,
    );
  }
}

class Responsive {
  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 768;
  
  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 768 &&
      MediaQuery.of(context).size.width < 1200;
  
  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1200;

  static double getValue(
    BuildContext context, {
    required double mobile,
    double? tablet,
    required double desktop,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet ?? desktop;
    return desktop;
  }

  static T getWidget<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    required T desktop,
  }) {
    if (isMobile(context)) return mobile;
    if (isTablet(context)) return tablet ?? desktop;
    return desktop;
  }
}
