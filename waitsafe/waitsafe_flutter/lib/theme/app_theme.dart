// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Semantic and tonal surface tokens for the WaitSafe Quiet Luxury theme.
@immutable
class WaitSafeColors extends ThemeExtension<WaitSafeColors> {
  const WaitSafeColors({
    required this.cobalt,
    required this.cobaltTint,
    required this.cobaltDeep,
    required this.safe,
    required this.safeTint,
    required this.grace,
    required this.graceTint,
    required this.alert,
    required this.alertTint,
    required this.surface,
    required this.surfaceContainer,
    required this.surfaceNested,
    required this.textPrimary,
    required this.textSecondary,
  });

  final Color cobalt;
  final Color cobaltTint;
  final Color cobaltDeep;
  final Color safe;
  final Color safeTint;
  final Color grace;
  final Color graceTint;
  final Color alert;
  final Color alertTint;
  final Color surface;
  final Color surfaceContainer;
  final Color surfaceNested;
  final Color textPrimary;
  final Color textSecondary;

  static const light = WaitSafeColors(
    cobalt: AppTheme.cobaltBlue,
    cobaltTint: AppTheme.cobaltTint,
    cobaltDeep: AppTheme.cobaltDeep,
    safe: AppTheme.safeGreen,
    safeTint: AppTheme.safeTint,
    grace: AppTheme.graceAmber,
    graceTint: AppTheme.graceTint,
    alert: AppTheme.alertRed,
    alertTint: AppTheme.alertTint,
    surface: Color(0xFFF2F2F7),
    surfaceContainer: Color(0xFFFFFFFF),
    surfaceNested: Color(0xFFE5E5EA),
    textPrimary: Color(0xFF111111),
    textSecondary: Color(0xFF636366),
  );

  static const dark = WaitSafeColors(
    cobalt: AppTheme.cobaltBlue,
    cobaltTint: Color(0xFF1B2358),
    cobaltDeep: Color(0xFF8C9EFF),
    safe: Color(0xFF34D399),
    safeTint: Color(0xFF0E2F21),
    grace: Color(0xFFFBBF24),
    graceTint: Color(0xFF3B2809),
    alert: Color(0xFFF87171),
    alertTint: Color(0xFF3E1614),
    surface: Color(0xFF000000),
    surfaceContainer: Color(0xFF1C1C1E),
    surfaceNested: Color(0xFF2C2C2E),
    textPrimary: Color(0xFFFFFFFF),
    textSecondary: Color(0xFFAEAEB2),
  );

  @override
  WaitSafeColors copyWith({
    Color? cobalt,
    Color? cobaltTint,
    Color? cobaltDeep,
    Color? safe,
    Color? safeTint,
    Color? grace,
    Color? graceTint,
    Color? alert,
    Color? alertTint,
    Color? surface,
    Color? surfaceContainer,
    Color? surfaceNested,
    Color? textPrimary,
    Color? textSecondary,
  }) {
    return WaitSafeColors(
      cobalt: cobalt ?? this.cobalt,
      cobaltTint: cobaltTint ?? this.cobaltTint,
      cobaltDeep: cobaltDeep ?? this.cobaltDeep,
      safe: safe ?? this.safe,
      safeTint: safeTint ?? this.safeTint,
      grace: grace ?? this.grace,
      graceTint: graceTint ?? this.graceTint,
      alert: alert ?? this.alert,
      alertTint: alertTint ?? this.alertTint,
      surface: surface ?? this.surface,
      surfaceContainer: surfaceContainer ?? this.surfaceContainer,
      surfaceNested: surfaceNested ?? this.surfaceNested,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
    );
  }

  @override
  WaitSafeColors lerp(ThemeExtension<WaitSafeColors>? other, double t) {
    if (other is! WaitSafeColors) return this;
    return WaitSafeColors(
      cobalt: Color.lerp(cobalt, other.cobalt, t)!,
      cobaltTint: Color.lerp(cobaltTint, other.cobaltTint, t)!,
      cobaltDeep: Color.lerp(cobaltDeep, other.cobaltDeep, t)!,
      safe: Color.lerp(safe, other.safe, t)!,
      safeTint: Color.lerp(safeTint, other.safeTint, t)!,
      grace: Color.lerp(grace, other.grace, t)!,
      graceTint: Color.lerp(graceTint, other.graceTint, t)!,
      alert: Color.lerp(alert, other.alert, t)!,
      alertTint: Color.lerp(alertTint, other.alertTint, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceContainer:
          Color.lerp(surfaceContainer, other.surfaceContainer, t)!,
      surfaceNested: Color.lerp(surfaceNested, other.surfaceNested, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
    );
  }
}

/// Convenience accessor for WaitSafe semantic color tokens.
extension WaitSafeThemeX on BuildContext {
  WaitSafeColors get wsColors =>
      Theme.of(this).extension<WaitSafeColors>() ?? WaitSafeColors.light;
}

/// Quiet Luxury design system for WaitSafe.
/// Borderless tonal hierarchy anchored by Cobalt Blue (#233ED9).
class AppTheme {
  AppTheme._();

  // Brand & semantic colors
  static const Color cobaltBlue = Color(0xFF233ED9);
  static const Color cobaltTint = Color(0xFFF0EFFF);
  static const Color cobaltDeep = Color(0xFF001B96);

  static const Color safeGreen = Color(0xFF0A6B3A);
  static const Color safeTint = Color(0xFFE8F7EF);

  static const Color graceAmber = Color(0xFFB45309);
  static const Color graceTint = Color(0xFFFEF3C7);

  static const Color alertRed = Color(0xFFB42318);
  static const Color alertTint = Color(0xFFFEE4E2);

  // Corner radii
  static const double radiusButton = 12;
  static const double radiusNested = 14;
  static const double radiusCard = 20;
  static const double radiusPill = 9999;

  // Spacing
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceOuter = 20;
  static const double spaceSection = 24;
  static const double spaceSectionLg = 32;

  /// Motion timings matching the Quiet Luxury spec.
  static const Duration stateChangeDuration = Duration(milliseconds: 120);
  static const Duration surfaceEnterDuration = Duration(milliseconds: 240);
  static const Curve easeOutQuint = Cubic(0.2, 0, 0, 1);

  /// Applies Inter with tabular numerals for timers, ETAs, and coordinates.
  static TextStyle tabular(TextStyle base) {
    return base.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static ThemeData light() => _build(Brightness.light, WaitSafeColors.light);
  static ThemeData dark() => _build(Brightness.dark, WaitSafeColors.dark);

  static ThemeData _build(Brightness brightness, WaitSafeColors c) {
    final isDark = brightness == Brightness.dark;
    final colorScheme = ColorScheme(
      brightness: brightness,
      primary: cobaltBlue,
      onPrimary: Colors.white,
      primaryContainer: c.cobaltTint,
      onPrimaryContainer: isDark ? Colors.white : cobaltDeep,
      secondary: c.safe,
      onSecondary: isDark ? Colors.black : Colors.white,
      secondaryContainer: c.safeTint,
      onSecondaryContainer: c.textPrimary,
      tertiary: c.grace,
      onTertiary: isDark ? Colors.black : Colors.white,
      tertiaryContainer: c.graceTint,
      onTertiaryContainer: c.textPrimary,
      error: c.alert,
      onError: isDark ? Colors.black : Colors.white,
      errorContainer: c.alertTint,
      onErrorContainer: isDark ? Colors.white : alertRed,
      surface: c.surface,
      onSurface: c.textPrimary,
      surfaceContainerHighest: c.surfaceNested,
      onSurfaceVariant: c.textSecondary,
      outline: Colors.transparent,
      outlineVariant: Colors.transparent,
    );

    final baseText = GoogleFonts.interTextTheme(
      isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme,
    );

    final textTheme = baseText.copyWith(
      displayLarge: baseText.displayLarge?.copyWith(
        fontSize: 32,
        height: 38 / 32,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.6,
        color: c.textPrimary,
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
      headlineLarge: baseText.headlineLarge?.copyWith(
        fontSize: 28,
        height: 34 / 28,
        fontWeight: FontWeight.w700,
        letterSpacing: -0.5,
        color: c.textPrimary,
      ),
      headlineMedium: baseText.headlineMedium?.copyWith(
        fontSize: 22,
        height: 28 / 22,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.3,
        color: c.textPrimary,
      ),
      titleLarge: baseText.titleLarge?.copyWith(
        fontSize: 18,
        height: 24 / 18,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.2,
        color: c.textPrimary,
      ),
      titleMedium: baseText.titleMedium?.copyWith(
        fontSize: 16,
        height: 22 / 16,
        fontWeight: FontWeight.w600,
        letterSpacing: -0.1,
        color: c.textPrimary,
      ),
      bodyLarge: baseText.bodyLarge?.copyWith(
        fontSize: 16,
        height: 24 / 16,
        fontWeight: FontWeight.w400,
        color: c.textPrimary,
      ),
      bodyMedium: baseText.bodyMedium?.copyWith(
        fontSize: 14,
        height: 20 / 14,
        fontWeight: FontWeight.w400,
        color: c.textSecondary,
      ),
      labelLarge: baseText.labelLarge?.copyWith(
        fontSize: 15,
        height: 20 / 15,
        fontWeight: FontWeight.w600,
        color: c.textPrimary,
      ),
      labelMedium: baseText.labelMedium?.copyWith(
        fontSize: 13,
        height: 18 / 13,
        fontWeight: FontWeight.w500,
        color: c.textSecondary,
      ),
      labelSmall: baseText.labelSmall?.copyWith(
        fontSize: 12,
        height: 14 / 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
        color: c.textSecondary,
      ),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: c.surface,
      textTheme: textTheme,
      extensions: [c],
      appBarTheme: AppBarTheme(
        backgroundColor: c.surface,
        foregroundColor: c.textPrimary,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: textTheme.headlineMedium,
      ),
      cardTheme: CardThemeData(
        color: c.surfaceContainer,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: cobaltBlue,
          foregroundColor: Colors.white,
          elevation: 0,
          minimumSize: const Size.fromHeight(52),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          backgroundColor: c.surfaceContainer,
          foregroundColor: c.textPrimary,
          side: BorderSide.none,
          elevation: 0,
          minimumSize: const Size.fromHeight(48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: cobaltBlue,
          textStyle: textTheme.labelLarge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusButton),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: c.surfaceNested,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusNested),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusNested),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusNested),
          borderSide: const BorderSide(color: cobaltBlue, width: 1.5),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: c.surfaceContainer,
        indicatorColor: c.cobaltTint,
        elevation: 0,
        height: 68,
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return textTheme.labelSmall!.copyWith(
            color: selected ? cobaltBlue : c.textSecondary,
            fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          final selected = states.contains(WidgetState.selected);
          return IconThemeData(
            color: selected ? cobaltBlue : c.textSecondary,
            size: 24,
          );
        }),
      ),
      dividerTheme: const DividerThemeData(
        color: Colors.transparent,
        space: 16,
        thickness: 0,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusNested),
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: c.surfaceContainer,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radiusCard),
        ),
      ),
    );
  }
}
