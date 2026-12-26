import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Exact Dual-Theme Design Tokens for MyWardrobe
/// Light Mode: Soft Cream / Warm Beige / Terracotta / Dark Brown
/// Dark Mode: Warm Editorial Dark (Deep Espresso / Warm Charcoal / Soft Cocoa / Warm Terracotta)
class AppColors {
  AppColors._();

  // Light Mode Palette
  static const Color lightBg = Color(0xFFF7F3EB); // Soft Cream
  static const Color lightSurface = Color(0xFFFFFFFF); // Crisp White
  static const Color lightSurfaceAlt = Color(0xFFE8DDCD); // Warm Beige
  static const Color lightAccent = Color(0xFFA66C52); // Terracotta
  static const Color lightSecondary = Color(0xFFB99B7B); // Muted Brown
  static const Color lightTextPrimary = Color(0xFF49382F); // Dark Brown
  static const Color lightTextSecondary = Color(0xA649382F); // 65% Dark Brown
  static const Color lightBorder = Color(0xFFEDE4D6);
  static const Color lightDanger = Color(0xFF9A4B33);
  static const Color lightOlivePill = Color(0xFFE6E6DC);

  // Dark Mode Palette (Warm Editorial Dark — NOT harsh pure black)
  static const Color darkBg = Color(0xFF1C1714); // Deep Espresso
  static const Color darkSurface = Color(0xFF27201C); // Warm Charcoal
  static const Color darkSurfaceAlt = Color(0xFF332A24); // Soft Cocoa
  static const Color darkAccent = Color(0xFFC88266); // Warm Terracotta (lifted for contrast)
  static const Color darkSecondary = Color(0xFFA88E75); // Muted Sand
  static const Color darkTextPrimary = Color(0xFFF5EFE6); // Soft Cream
  static const Color darkTextSecondary = Color(0xA6F5EFE6); // 65% Soft Cream
  static const Color darkBorder = Color(0xFF3D322B); // 1px hairline border
  static const Color darkDanger = Color(0xFFD9866A);
  static const Color darkOlivePill = Color(0xFF2F3027);

  // Radii & Spacing
  static const double radiusCard = 18;
  static const double radiusHero = 20;
  static const double radiusInput = 12;
  static const double radiusPill = 999;
  static const double screenPadding = 20;
}

/// ThemeExtension for convenient surface, border, and soft elevation lookup
@immutable
class WardrobeThemeExt extends ThemeExtension<WardrobeThemeExt> {
  final Color surfaceAlt;
  final Color border;
  final Color textSecondary;
  final Color danger;
  final Color olivePill;
  final List<BoxShadow> softShadow;
  final bool isDark;

  const WardrobeThemeExt({
    required this.surfaceAlt,
    required this.border,
    required this.textSecondary,
    required this.danger,
    required this.olivePill,
    required this.softShadow,
    required this.isDark,
  });

  static WardrobeThemeExt of(BuildContext context) {
    return Theme.of(context).extension<WardrobeThemeExt>() ?? light;
  }

  static const WardrobeThemeExt light = WardrobeThemeExt(
    surfaceAlt: AppColors.lightSurfaceAlt,
    border: AppColors.lightBorder,
    textSecondary: AppColors.lightTextSecondary,
    danger: AppColors.lightDanger,
    olivePill: AppColors.lightOlivePill,
    isDark: false,
    softShadow: [
      BoxShadow(
        color: Color(0x0F49382F), // rgba(73, 56, 47, 0.06)
        blurRadius: 16,
        offset: Offset(0, 4),
      ),
    ],
  );

  static const WardrobeThemeExt dark = WardrobeThemeExt(
    surfaceAlt: AppColors.darkSurfaceAlt,
    border: AppColors.darkBorder,
    textSecondary: AppColors.darkTextSecondary,
    danger: AppColors.darkDanger,
    olivePill: AppColors.darkOlivePill,
    isDark: true,
    softShadow: [], // Use 1px hairline border #3D322B instead of heavy shadows
  );

  @override
  WardrobeThemeExt copyWith({
    Color? surfaceAlt,
    Color? border,
    Color? textSecondary,
    Color? danger,
    Color? olivePill,
    List<BoxShadow>? softShadow,
    bool? isDark,
  }) {
    return WardrobeThemeExt(
      surfaceAlt: surfaceAlt ?? this.surfaceAlt,
      border: border ?? this.border,
      textSecondary: textSecondary ?? this.textSecondary,
      danger: danger ?? this.danger,
      olivePill: olivePill ?? this.olivePill,
      softShadow: softShadow ?? this.softShadow,
      isDark: isDark ?? this.isDark,
    );
  }

  @override
  WardrobeThemeExt lerp(ThemeExtension<WardrobeThemeExt>? other, double t) {
    if (other is! WardrobeThemeExt) return this;
    return WardrobeThemeExt(
      surfaceAlt: Color.lerp(surfaceAlt, other.surfaceAlt, t)!,
      border: Color.lerp(border, other.border, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
      olivePill: Color.lerp(olivePill, other.olivePill, t)!,
      softShadow: t < 0.5 ? softShadow : other.softShadow,
      isDark: t >= 0.5 ? other.isDark : isDark,
    );
  }
}

class AppTheme {
  AppTheme._();

  static TextTheme _buildTextTheme(Color primary, Color secondary) {
    return GoogleFonts.poppinsTextTheme().copyWith(
      headlineLarge: GoogleFonts.poppins(
        fontSize: 26,
        fontWeight: FontWeight.w600,
        height: 1.18,
        letterSpacing: -0.4,
        color: primary,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        height: 1.2,
        letterSpacing: -0.3,
        color: primary,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        height: 1.22,
        letterSpacing: -0.2,
        color: primary,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        height: 1.28,
        color: primary,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        height: 1.32,
        color: primary,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        height: 1.35,
        color: primary,
      ),
      bodyLarge: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.48,
        color: primary,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        height: 1.45,
        color: secondary,
      ),
      labelLarge: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.w500,
        color: primary,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: primary,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: secondary,
      ),
    );
  }

  static ThemeData get lightTheme {
    final textTheme = _buildTextTheme(
      AppColors.lightTextPrimary,
      AppColors.lightTextSecondary,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBg,
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightAccent,
        onPrimary: Colors.white,
        secondary: AppColors.lightSecondary,
        onSecondary: AppColors.lightTextPrimary,
        surface: AppColors.lightSurface,
        onSurface: AppColors.lightTextPrimary,
        error: AppColors.lightDanger,
        onError: Colors.white,
        outline: AppColors.lightBorder,
      ),
      textTheme: textTheme,
      extensions: const [WardrobeThemeExt.light],
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.lightBg,
        foregroundColor: AppColors.lightTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.lightAccent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          elevation: 0,
          textStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusInput),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.lightTextPrimary,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: AppColors.lightSecondary, width: 1.4),
          textStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusInput),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.lightTextPrimary.withValues(alpha: 0.45),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.lightSurfaceAlt, width: 1.25),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.lightSurfaceAlt, width: 1.25),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.lightAccent, width: 1.5),
        ),
      ),
    );
  }

  static ThemeData get darkTheme {
    final textTheme = _buildTextTheme(
      AppColors.darkTextPrimary,
      AppColors.darkTextSecondary,
    );
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBg,
      colorScheme: const ColorScheme.dark(
        primary: AppColors.darkAccent,
        onPrimary: Colors.white,
        secondary: AppColors.darkSecondary,
        onSecondary: AppColors.darkBg,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkTextPrimary,
        error: AppColors.darkDanger,
        onError: AppColors.darkBg,
        outline: AppColors.darkBorder,
      ),
      textTheme: textTheme,
      extensions: const [WardrobeThemeExt.dark],
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.darkBg,
        foregroundColor: AppColors.darkTextPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: textTheme.titleLarge,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkAccent,
          foregroundColor: Colors.white,
          minimumSize: const Size.fromHeight(48),
          elevation: 0,
          textStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusInput),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.darkTextPrimary,
          minimumSize: const Size.fromHeight(48),
          side: const BorderSide(color: AppColors.darkBorder, width: 1.4),
          textStyle: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppColors.radiusInput),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        hintStyle: textTheme.bodyMedium?.copyWith(
          color: AppColors.darkTextPrimary.withValues(alpha: 0.45),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.darkBorder, width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.darkBorder, width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppColors.radiusInput),
          borderSide: const BorderSide(color: AppColors.darkAccent, width: 1.5),
        ),
      ),
    );
  }
}

/// Helper surface decoration that switches cleanly between soft drop shadows
/// (Light Mode) and 1px hairline borders #3D322B (Dark Mode).
BoxDecoration editorialCardDecoration(
  BuildContext context, {
  Color? color,
  double radius = AppColors.radiusCard,
  Color? borderColor,
  double borderWidth = 1,
}) {
  final ext = WardrobeThemeExt.of(context);
  final scheme = Theme.of(context).colorScheme;
  return BoxDecoration(
    color: color ?? scheme.surface,
    borderRadius: BorderRadius.circular(radius),
    border: ext.isDark || borderColor != null
        ? Border.all(color: borderColor ?? ext.border, width: borderWidth)
        : null,
    boxShadow: ext.softShadow,
  );
}
