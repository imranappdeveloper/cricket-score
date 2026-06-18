import 'package:flutter/material.dart';

abstract final class AppColors {
  /// Electric neon green — primary brand color.
  static const primary = Color(0xFF39FF14);
  static const accent = primary;

  static const live = Color(0xFFFF6B6B);
  static const upcoming = Color(0xFF4FC3F7);
  static const result = Color(0xFF7CFF9E);
  static const surfaceLight = Color(0xFFF8FAFC);
  static const onGlass = Color(0xFFF1F5F9);
  static const onGlassMuted = Color(0xFF94A3B8);
  static const onPrimary = Color(0xFF061406);
}

abstract final class AppGradients {
  static const background = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF030A03),
      Color(0xFF061206),
      Color(0xFF0A1A0A),
      Color(0xFF050F05),
    ],
    stops: [0.0, 0.35, 0.7, 1.0],
  );
}

abstract final class AppSpacing {
  static const xs = 4.0;
  static const sm = 8.0;
  static const md = 16.0;
  static const lg = 24.0;
  static const xl = 32.0;
}

abstract final class AppRadius {
  static const card = 20.0;
  static const chip = 24.0;
  static const pill = 999.0;
}

class AppTheme {
  static ThemeData light() {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.dark,
    ).copyWith(
      surface: const Color(0xFF0F1A0F),
      onSurface: AppColors.onGlass,
      onSurfaceVariant: AppColors.onGlassMuted,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: const Color(0xFF00E676),
      outline: AppColors.onGlassMuted,
      outlineVariant: const Color(0xFF1F3D1F),
    );

    final textTheme = Typography.material2021().white.copyWith(
          displaySmall: const TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
          ),
          headlineSmall: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.3,
          ),
          titleLarge: const TextStyle(
            fontWeight: FontWeight.w700,
            letterSpacing: -0.2,
          ),
          titleMedium: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
          bodyLarge: const TextStyle(
            height: 1.45,
          ),
          labelLarge: const TextStyle(
            fontWeight: FontWeight.w600,
            letterSpacing: 0.2,
          ),
        );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.onGlass,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w800,
          letterSpacing: -0.3,
        ),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        color: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        backgroundColor: Colors.white.withValues(alpha: 0.06),
        selectedColor: AppColors.accent.withValues(alpha: 0.2),
        disabledColor: Colors.white.withValues(alpha: 0.04),
        labelStyle: textTheme.labelLarge!,
        secondaryLabelStyle: textTheme.labelLarge!,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.chip),
          side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
        ),
        side: BorderSide(color: Colors.white.withValues(alpha: 0.12)),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.primary.withValues(alpha: 0.85),
          foregroundColor: AppColors.onPrimary,
          elevation: 0,
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm + 2,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.chip),
          ),
        ),
      ),
      dividerTheme: DividerThemeData(
        color: Colors.white.withValues(alpha: 0.08),
        thickness: 1,
      ),
      listTileTheme: const ListTileThemeData(
        contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: AppColors.accent,
      ),
    );
  }
}